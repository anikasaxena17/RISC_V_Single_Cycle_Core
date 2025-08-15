`include "PC.v"
`include "Instruction_Memory.v"
`include "Register_file.v"
`include "Sign_Extender.v"
`include "ALU.v"
`include "Control_Unit_Top.v"
`include "Data_Memory.v"
`include "PC_Adder.v"
`include "MUX_2x1.v"



module Single_Cycle_Top (clk,rst);
    input clk,rst;
    wire [31:0] PC, PCnext, Instruction, ImmExtended, SrcB,Result;
    wire [31:0] RD1, RD2, ALUResult, ReadData;
    wire zero,RegWrite,ImmSrc,MemWrite,ALUSrc,ResultSrc;
    wire [1:0] ALUop;
    wire [2:0] ALUControl;

    PC PC(
        .clk(clk),
        .PCnext(PCnext),
        .PC(PC),
        .reset(rst)
    );

    PC_Adder PC_Adder (
        .a(PC),
        .b(32'd4),
        .c(PCnext)
    );

    Instruction_Memory Instruction_Memory(
        .A(PC),
        .rst(rst),
        .RD(Instruction)
    );

    MUX_2x1 MUX_2x1_2(
        .A(ALUResult),
        .B(ReadData),
        .Sel(ResultSrc),
        .Out(Result)
    );

    Register_file Register_file(
        .clk(clk),
        .rst(rst),
        .A1(Instruction[19:15]), // rs1
        .A2(Instruction[24:20]), // rs2
        .A3(Instruction[11:7]), // rd
        .WD3(Result),
        .WE3(RegWrite),
        .RD1(RD1),
        .RD2(RD2)
    );

    Sign_Extender Sign_Extender(
        .in(Instruction),
        .out(ImmExtended),
        .ImmSrc(ImmSrc)
    );

    MUX_2x1 MUX_2x1(
        .A(RD2),
        .B(ImmExtended),
        .Sel(ALUSrc),
        .Out(SrcB)
    );

    ALU ALU(
        .A(RD1),
        .B(SrcB),
        .Result(ALUResult),
        .ALUControl(ALUControl),
        .OverFlow(),
        .Carry(),
        .Zero(zero),
        .Negative()
    );

    Control_Unit_Top Control_Unit_Top(
        .Op(Instruction[6:0]),
        .RegWrite(RegWrite),
        .ImmSrc(ImmSrc),
        .ALUSrc(ALUSrc),
        .MemWrite(MemWrite),
        .ResultSrc(ResultSrc),
        .PCSrc(),
        .funct3(Instruction[14:12]),
        .funct7(Instruction[31:25]),
        .ALUControl(ALUControl),
        .zero(zero)
    );

    Data_Memory Data_Memory(
        .clk(clk),
        .A(ALUResult),
        .WD(RD2),
        .WE(MemWrite),
        .RD(ReadData)
    );

    
endmodule