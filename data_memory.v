module data_memory(

        input clk,
        input we,

        input [31:0] addr,
        input [31:0] write_data,

        output [31:0] read_data

);

reg [31:0] mem [0:255];

initial begin
      mem[0] = 32'd10;
end

always @(posedge clk) begin

           if(we)
               mem[addr[31:2]] <= write_data;

end

assign read_data = mem[addr[31:2]];

endmodule
