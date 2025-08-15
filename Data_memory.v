module Data_memory (clk,A,WE,WD,RD,rst);
    input clk,WE,rst;
    input [31:0] A,WD;
    output reg [31:0] RD;

    reg [31:0] mem [1023:0];
    always @(posedge clk or negedge rst) begin
            if (WE) begin
                mem[A[31:0]] <= WD; // Write data to memory
            end 
    end
    assign RD = (~rst) ? 32'd0 : mem[A];

    initial begin
        mem[28] = 32'h00000020; // Initializing memory location 28 with value 32
    end
    
endmodule