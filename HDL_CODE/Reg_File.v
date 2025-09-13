
module Reg_File(
	input clk,reset,RegWrite,
	input [4:0] rs1,rs2,Rd,
	input [31:0]  Write_data,
	output [31:0] read_data1,read_data2
);

reg [31:0] Registers;
integer i;
always @(posedge clk or posedge reset) begin
if(reset) begin
	for(i =0;i<32;i = i+1) begin
		Registers[i] <= 32'b0;
	end

end else if(RegWrite) begin
	Registers[Rd] <= Write_data;
end
end
assign read_data1 = Registers[rs1];
assign read_data2 = Registers[rs2];
endmodule 