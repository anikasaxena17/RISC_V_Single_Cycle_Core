module Control_Unit (zero, op, PCSrc, ResultSrc, MemWrite, ALUSrc, ImmSrc, RegWrite, ALUOp);
    input [6:0] op;
    input zero;
    output reg PCSrc, ResultSrc, MemWrite, ALUSrc, RegWrite;
    output reg [1:0] ImmSrc,ALUOp;
    wire branch;

    assign RegWrite = (op == 7'b0000011) || (op == 7'b0110011) ? 1'b1 : 1'b0;
    assign MemWrite = (op == 7'b0100011) ? 1'b1 : 1'b0;
    assign ALUSrc = (op == 7'b0000011) || (op == 7'b0100011) || (op == 7'b0100011) ? 1'b1 : 1'b0;
    assign ResultSrc = (op == 7'b0000011) ? 1'b1 : 1'b0;
    assign branch = (op == 7'b1100011) ? 1'b1 : 1'b0;
    assign ImmSrc = (op == 7'b0000011) ? 2'b00 : 
                (op == 7'b0100011) ? 2'b01 : 
                (op == 7'b1100011) ? 2'b10 :  2'b00;
    assign ALUOp = (op == 7'b0000011) || (op == 7'b0100011) ? 2'b00 :
                (op == 7'b0110011) ? 2'b10 :
                (op == 7'b1100011) ? 2'b01 : 2'b00;

    assign PCSrc = branch & zero;
    
endmodule