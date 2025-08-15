module Register_file (clk,rst,A1,A2,A3,WD3,WE3,RD1,RD2);
    input clk,rst,WE3;
    input [4:0] A1,A2,A3;
    input [31:0] WD3;
    output reg [31:0] RD1,RD2;

    reg [31:0] mem [31:0];
    always @(posedge clk) begin
            if(WE3) mem[A3] <= WD3;
    end
    assign RD1 = (~rst) ? 32'd0 : mem[A1];
    assign RD2 = (~rst) ? 32'd0 : mem[A2];

    initial begin
        mem[9] = 32'h00000020; // Initializing register x9 with value 10
    end
    
endmodule