module PC_Adder (a,b,c);
    input [31:0] a,b;
    output [31:0] c;

    assign c = a + b; // Add the two inputs to get the next PC value
    
endmodule