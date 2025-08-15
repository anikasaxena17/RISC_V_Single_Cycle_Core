module PC (clk,PCnext,PC,reset);
    input clk, reset;
    input [31:0] PCnext;
    output reg [31:0] PC;
    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            PC <= 32'b0; // Reset PC to 0
        end else begin
            PC <= PCnext; // Update PC with the next value
        end
    end
    
endmodule