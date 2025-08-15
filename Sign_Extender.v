module Sign_Extender (in, out, ImmSrc);
    input [31:0] in;
    output [31:0] out;
    input ImmSrc;

    assign out = (ImmSrc) ? {{20{in[31]}},in[31:25],in[11:7]} : {{20{in[31]}},in[31:20]};

    
endmodule