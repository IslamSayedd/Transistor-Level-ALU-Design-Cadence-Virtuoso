module ALU_tb();
    reg clk_tb;
    reg rst_tb;
    reg signed [3:0] A_tb , B_tb;
    reg [3:0] sel_tb;
    wire signed [7:0] Y_DUT , Y_REF;
    ALU_DUT DUT( clk_tb , rst_tb , A_tb , B_tb , sel_tb , Y_DUT);
    ALU_REF REF( clk_tb , rst_tb , A_tb , B_tb , sel_tb , Y_REF);
    integer i;
    integer Count_Pass = 0;
    integer Count_Fail = 0;
    initial begin
        clk_tb=0;
        forever begin
            #5 clk_tb=~clk_tb;
        end
    end

    initial begin
        rst_tb=1;
        @(negedge clk_tb);
        rst_tb=0;
        for ( i=0; i<112 ; i=i+1) begin
            A_tb = $random;
            B_tb = $random;

            if (A_tb <= B_tb) begin //Forcing A to be always greater than B
                A_tb = B_tb + 1;
            end

            sel_tb = i % 16;
            
            if (Y_DUT == Y_REF) begin
                $display("Test Case For Sel = %d Passed  " , sel_tb );
                @(negedge clk_tb)
                @(negedge clk_tb)
                $display("A = %d , B = %d ,  Y_DUT = %d , Y_REF = %d  , at Time "  , A_tb , B_tb, Y_DUT , Y_REF , $time);
                Count_Pass = Count_Pass + 1;
            end else begin
                $display("Test Case For Sel = %d Failed  " , sel_tb );
                @(negedge clk_tb)
                @(negedge clk_tb)
                $display("A = %d , B = %d ,  Y_DUT = %d , Y_REF = %d  , at Time "  , A_tb , B_tb, Y_DUT , Y_REF , $time);
                Count_Fail = Count_Fail + 1;
                $stop;
            end
            @(negedge clk_tb);
        end
        $display("Pass Count = %d , Fail Count = %d "  ,  Count_Pass, Count_Fail );
        $stop;
    end
endmodule