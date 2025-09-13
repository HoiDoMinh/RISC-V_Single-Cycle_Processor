
module module_top(
input clk,reset
);
//declare 
wire [31:0] PC_top,instruction_top,Rd1_top,Rd2_top,ImmExt_top,mux1_top,
Sum_out_top,nexttoPC_top,PCin_top,address_top,Memdata_top,WriteBack_top;
wire RegWrite_top,Branch_top,sel2_top,MemtoReg_top,MemWrite_top,MemRead_top;
wire zero_top;
wire [1:0] ALUOp_top,ALUSrc_top;
wire [3:0] control_top;
//program counter
Program_Counter pc(
.clk(clk),
.reset(reset),
.PC_in(PCin_top),
.PC_out(PC_top));
//pc adder 
PCPlus4 pc_adder(
.fromPC(PC_top),
.nexttoPC(nexttoPC_top));
//instruction mem
Instruction_Memory istr_mem(
.clk(clk),
.reset(reset),
.read_address(PC_top),
.instruction_out(instruction_top));

//Registers File
Reg_File reg_file(
.clk(clk),.reset(reset),.RegWrite(RegWrite_top),
.rs1(instruction_top[19:15]),.rs2(instruction_top[24:20]),.Rd(instruction_top[11:7]),
.Write_data(WriteBack_top),
.read_data1(Rd1_top),.read_data2(Rd2_top)
);
//Immediate Gen
ImmGen imm_gen(
.opcode(instruction_top[6:0]),
.instruction(instruction_top),
.ImmExt(ImmExt_top)
);

//Control Unit

Control_Unit control_unit(
.instruction(instruction_top[6:0]),
.Branch(Branch_top),.MemRead(MemRead_top),.MemtoReg(MemtoReg_top),.MemWrite(MemWrite_top),.ALUSrc(ALUSrc_top),.RegWrite(RegWrite_top),
.ALUOp(ALUOp_top)

);
//ALU Control
ALU_control alu_control(
.fun7(instruction_top[30]),
.fun3(instruction_top[14:12]),
.ALUOp(ALUOp_top),
.Control_out(control_top)
);
//ALU
ALU alu(
.A(Rd1_top),.B(mux1_top),
.Control_in(control_top),
.zero(zero_top),
.ALU_Result(address_top)
);
//ALU MUX
MUX1 mux1(
.sel1(ALUSrc_top),
.A1(Rd2_top),.B1(ImmExt_top),
.Mux1_out(mux1_top)
);
//Adder 
Adder adder(
.in_1(PC_top),.in_2(ImmExt_top),
.sum_out(Sum_out_top)
);

//AND
AND_Logic andlogic(
.branch(Branch_top),.zero(zero_top),
.and_out(sel2_top)

);
//PC IN MUX
MUX2 mux2(
.sel2(sel2_top),
.A2(nexttoPC_top),.B2(Sum_out_top),
.Mux2_out(PCin_top)
);
//DATA MEMORY
Data_Memory data_mem(
.clk(clk),.reset(reset),.MemWrite(MemWrite_top),.MemRead(MemRead_top),
.read_address(address_top),.Write_data(Rd2_top),
.MemData_out(Memdata_top)

);
//MUX 3
MUX3 mux3(
.sel3(MemtoReg_top),
.A3(address_top),.B3(Memdata_top),
.Mux3_out(WriteBack_top)
);

endmodule 