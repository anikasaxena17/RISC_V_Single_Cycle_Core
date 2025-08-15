module MUX_2x1 (A, B, Sel, Out);
    input [31:0] A, B; // 32-bit inputs
    input Sel; // Select signal
    output reg [31:0] Out; // 32-bit output

    always @(*) begin
        if (Sel) begin
            Out = B; // If Sel is high, output B
        end else begin
            Out = A; // If Sel is low, output A
        end
    end

endmodule