module Single_Cycle_Top_Tb ();
    
    reg clk=1'b1,rst;

    Single_Cycle_Top Single_Cycle_Top(
                                .clk(clk),
                                .rst(rst)
    );

    initial begin
        $monitor("Time: %0d, PC: %h, Instruction: %h, RD1: %h, RD2: %h, Result: %h",
                 $time, Single_Cycle_Top.PC, Single_Cycle_Top.Instruction,
                 Single_Cycle_Top.RD1, Single_Cycle_Top.RD2, Single_Cycle_Top.Result);
    end

    always 
    begin
        clk = ~ clk;
        #50;  
        
    end
    
    initial
    begin
        rst <= 1'b0;
        #150;

        rst <=1'b1;
        #450;
        $finish;
    end
endmodule