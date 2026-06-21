module alu_control(

        input [6:0] opcode,
        input [2:0] funct3,
        input [6:0] funct7,

        output reg [3:0] alu_op

);

always @(*) begin

      case(opcode)

            7'b0010011: 
                 alu_op = 4'b0000; //ADDI

            7'b0110011:
            begin
                 case({funct7,funct3})

                     10'b0000000000: alu_op = 4'b0000; //ADD
                     10'b0100000000: alu_op = 4'b0001; //SUB
                     10'b0000000111: alu_op = 4'b0010; //AND
                     10'b0000000110: alu_op = 4'b0011; //OR
                     10'b0000000100: alu_op = 4'b0100; //XOR

                     default: alu_op = 4'b0000;

                endcase
           end

           default: alu_op = 4'b0000;

      endcase
end

endmodule
