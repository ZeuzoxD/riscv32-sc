`include "PC.v"
`include "Instruction_Memory.v"
`include "Register_File.v"
`include "Sign_Extend.v"
`include "ALU.v"
`include "Mux.v"
`include "Control_Unit_Top.v"
`include "DataMemory.v"
`include "PC_Adder.v"

module Single_Cycle_Top (
  input clk, rst
);

  wire [31:0] PC_Top, RD_Instr, RD1_Top, Imm_Ext_Top, ALUResult, ReadData, PCPlus4, RD2_Top, SrcB, Result;
  wire RegWrite, MemWrite, ALUSrc, ResultSrc;
  wire [1:0] ImmSrc;
  wire [2:0] ALUControl_Top;

  PC PC(
    .clk(clk),
    .rst(rst),
    .PC_Next(PCPlus4),
    .PC(PC_Top)
  );

  PC_Adder PC_Adder(
    .a(PC_Top),
    .b(32'd4),
    .c(PCPlus4)
  );

  Instruction_Memory Instruction_Memory(
    .rst(rst),
    .A(PC_Top),
    .RD(RD_Instr)
  );

  Register_File Register_File(
    .clk(clk),
    .rst(rst),
    .WE3(RegWrite),
    .WD3(Result),
    .A1(RD_Instr[19:15]),
    .A2(RD_Instr[24:20]),
    .A3(RD_Instr[11:7]),
    .RD1(RD1_Top),
    .RD2(RD2_Top)
  );

  Sign_Extend Sign_Extend(
    .In(RD_Instr),
    .ImmSrc(ImmSrc[0]),
    .Imm_Ext(Imm_Ext_Top)
  );

  Mux Mux_Register_to_ALU(
    .a(RD2_Top),
    .b(Imm_Ext_Top),
    .s(ALUSrc),
    .c(SrcB)
  );

  ALU ALU(
    .A(RD1_Top),
    .B(SrcB),
    .Result(ALUResult),
    .ALUControl(ALUControl_Top),
    .Overflow(),
    .Carry(),
    .Zero(),
    .Negative()
  );

  Control_Unit_Top Control_Unit_Top(
    .Op(RD_Instr[6:0]),
    .funct7(RD_Instr[31:25]),
    .funct3(RD_Instr[14:12]),
    .RegWrite(RegWrite),
    .ALUSrc(ALUSrc),
    .MemWrite(MemWrite),
    .ResultSrc(ResultSrc),
    .Branch(),
    .ImmSrc(ImmSrc),
    .ALUControl(ALUControl_Top)
  );
  
  DataMemory Data_Memory(
    .clk(clk),
    .rst(rst),
    .WE(MemWrite),
    .A(ALUResult),
    .WD(RD2_Top),
    .RD(ReadData)
  );

  Mux Mux_DataMemory_to_Register(
    .a(ALUResult),
    .b(ReadData),
    .s(ResultSrc),
    .c(Result)
  );

endmodule
