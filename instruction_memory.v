module instruction_memory(
    input [31:0] pc,
    output [31:0] instruction

);

reg [31:0] instr_mem [0:255];



initial begin

     instr_mem[0] = 32'h123452B7; // LUI x5,0x12345
     instr_mem[1] = 32'h12345317; // AUIPC x6,0x12345
     instr_mem[2] = 32'h008000EF; // JAL x1,+8
     instr_mem[3] = 32'h06300113; // skipped ADDI x2,x0,99
     instr_mem[4] = 32'h02000093; // ADDI x1,x0,32
     instr_mem[5] = 32'h00008067; // JALR x0,x1,0
     instr_mem[6] = 32'h04D00193; // ADDI x3,x0,77
     instr_mem[7] = 32'h00500213; // ADDI x4,x0,5

     instr_mem[8] = 32'h00500193; // x3=5 ADDI x3,x0,5

     instr_mem[9] = 32'h00A00093; // ADDI x1,x0,10
     instr_mem[10] = 32'h00A00113; // ADDI x2,x0,10

     instr_mem[11] = 32'h00208463; // BEQ x1,x2,+8

     instr_mem[12] = 32'h06300193; // ADDI x3,x0,99 (skip)

     instr_mem[13] = 32'h00500213; // ADDI x4,x0,5

     instr_mem[14] = 32'h00102023; // SW x1,0(x0)
     instr_mem[15] = 32'h00002103; // LW x2,0(x0)
     instr_mem[16] = 32'h002081B3; // ADD
     instr_mem[17] = 32'h402081B3; // SUB x3,x1,x2

     instr_mem[18] = 32'h0020F2B3; //AND
     instr_mem[19] = 32'h0020E333; //OR
     instr_mem[20] = 32'h0020C3B3; //XOR
      

end

assign instruction = instr_mem[pc[31:2]];

endmodule
