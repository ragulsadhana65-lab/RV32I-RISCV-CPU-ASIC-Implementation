module ALU_design(
    
    input [31:0] a,
    input [31:0] b,
    input [3:0] op,

    output reg [31:0] y
);

always @(*)begin
 
    case(op)
       4'b0000: y = a + b;
       4'b0001: y = a - b;
       4'b0010: y = a & b;
       4'b0011: y = a | b;

       default: y = 0;



    endcase
end

endmodule   
