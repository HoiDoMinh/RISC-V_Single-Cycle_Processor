
module PCPlus4(
	input [31:0] fromPC,
	output  [31:0] nexttoPC
);
assign nexttoPC = fromPC+4;
endmodule 