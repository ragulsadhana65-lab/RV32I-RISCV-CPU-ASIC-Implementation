module cpu_top(

     input clk,
     input reset,

     output [31:0] pc_out,
     output [31:0] instruction_out,
     output [31:0] alu_result_out,
     output [31:0] write_back_data_out

);


wire [31:0] pc;
wire [31:0] instruction;

wire [6:0] opcode;
wire [4:0] rd;
wire [4:0] rs1;
wire [4:0] rs2;
wire [2:0] funct3;
wire [6:0] funct7;
wire [12:0] imm;


wire reg_write;
wire alu_src;
wire [3:0] alu_op;

wire [31:0] rs1_data;
wire [31:0] rs2_data;

wire [31:0] alu_result;
wire [31:0] alu_b;

wire mem_read;
wire mem_write;
wire mem_to_reg;

wire [31:0] mem_read_data;
wire [31:0] write_back_data;

wire branch;
wire branch_taken;

wire [31:0] next_pc;
wire [31:0] branch_target;

wire jump;
wire [20:0] jal_imm;
wire [31:0] jump_target;

wire [31:0] pc_plus4;

wire [31:0] jalr_target;

wire lui_inst;
wire [31:0] lui_data;

wire auipc_inst;
wire [31:0] auipc_data;

assign pc_plus4 = pc + 32'd4;

assign alu_b = (alu_src) ? {{19{imm[12]}}, imm} : rs2_data;

assign write_back_data = lui_inst ? lui_data : auipc_inst ? auipc_data : jump ? pc_plus4 : (mem_to_reg ? mem_read_data : alu_result);

assign branch_taken = branch && (rs1_data == rs2_data);

assign branch_target = pc + {{19{imm[12]}},imm};

assign next_pc = (opcode == 7'b1100111) ? jalr_target : jump ? jump_target : (branch_taken ? branch_target : (pc +32'd4));

assign jal_imm = { instruction[31],
                   instruction[19:12],
                   instruction[20],
                   instruction[30:21],
                   1'b0};
assign jump_target = pc + {{11{jal_imm[20]}}, jal_imm};

assign jalr_target = rs1_data + {{19{imm[12]}},imm};

assign lui_inst = (opcode == 7'b0110111);

assign lui_data = {instruction[31:12],12'b0}; //upper immediate

assign auipc_inst = (opcode == 7'b0010111);
assign auipc_data = pc + {instruction[31:12],12'b0};

program_counter pc0(
     .clk(clk),
     .reset(reset),

     .next_pc(next_pc),

     .pc(pc)

);


instruction_memory imem(

       .pc(pc),
       .instruction(instruction)

);

instruction_decoder dec(

       .instruction(instruction),

       .opcode(opcode),
       .rd(rd),
       .rs1(rs1),
       .rs2(rs2),
       .funct3(funct3),
       .funct7(funct7),
       .imm(imm)
);


control_unit cu(
 
       .opcode(opcode),
 
       .reg_write(reg_write),
       .alu_src(alu_src),
       
       .mem_read(mem_read),
       .mem_write(mem_write),
       .mem_to_reg(mem_to_reg),
       .branch(branch),
       .jump(jump)
      

);

register_file rf(

      .clk(clk),
      .we(reg_write),
      
      .write_addr(rd),
      .write_data(write_back_data),

      .read_addr1(rs1),
      .read_addr2(rs2),

      .read_data1(rs1_data),
      .read_data2(rs2_data)
);

ALU_design alu0(
    
       .a(rs1_data),
       .b(alu_b),
       .op(alu_op),

       .y(alu_result)

);

data_memory dmem(

      .clk(clk),
      .we(mem_write),

      .addr(alu_result),
      .write_data(rs2_data),

      .read_data(mem_read_data)

);


alu_control alu_ctrl(

         .opcode(opcode),
         .funct3(funct3),
         .funct7(funct7),

         .alu_op(alu_op)

);
assign pc_out  = pc;
assign instruction_out = instruction;
assign alu_result_out  = alu_result;
assign write_back_data_out = write_back_data;

endmodule
