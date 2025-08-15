module ALU(A,B,Result,ALUControl,OverFlow,Carry,Zero,Negative);
input [31:0] A,B;
input [2:0] ALUControl;
output reg [31:0] Result;
output reg OverFlow, Carry, Zero, Negative;

wire [31:0] a_and_b, a_or_b, not_b;
assign a_and_b = A & B;
assign a_or_b = A | B;
assign not_b = ~B;

wire [31:0] mux_com;
assign mux_com = (ALUControl[0] == 1'b0) ? B : not_b;
wire [31:0] sum;
wire cout;
wire [31:0] slt;
assign {cout,sum} = A + mux_com + ALUControl[0];
assign slt = {31'b0, sum[31]};
assign Result = (ALUControl == 3'b000) ? sum : 
                (ALUControl == 3'b001) ? sum :
                (ALUControl == 3'b010) ? a_and_b : 
                (ALUControl == 3'b011) ? a_or_b :
                (ALUControl == 3'b101) ? slt : 32'b0;

assign Zero = ~& Result;
assign Negative = Result[31];
assign Carry = cout & (~ALUControl[1]);
wire signed_add = ~ALUControl[1] & ~ALUControl[0];
wire signed_sub = ~ALUControl[1] & ALUControl[0];
assign OverFlow = (signed_add & ((~A[31] & ~B[31] & sum[31]) | (A[31] & B[31] & ~sum[31]))) |
                  (signed_sub & ((~A[31] & B[31] & sum[31]) | (A[31] & ~B[31] & ~sum[31])));



    
endmodule