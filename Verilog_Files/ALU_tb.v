module ALU_tb();
    reg signed [3:0] A_tb , B_tb;
    reg [3:0] sel_tb;
    wire signed [7:0] Y_DUT , Y_REF;
    ALU_DUT DUT( A_tb , B_tb , sel_tb , Y_DUT);
    ALU_REF REF( A_tb , B_tb , sel_tb , Y_REF);
    integer i;
    initial begin
        for ( i=0; i<112 ; i=i+1) begin
            A_tb = $random;
            B_tb = $random;

            if (A_tb <= B_tb) begin //Forcing A to be always greater than B
                A_tb = B_tb + 1;
            end

            sel_tb = i % 16;
            #10;
            if (Y_DUT == Y_REF) begin
                $display("Test Case For Sel = %d Passed , A = %d , B = %d   , Y_DUT = %d , Y_REF = %d  , at Time " , sel_tb ,A_tb , B_tb , Y_DUT , Y_REF , $time);
            end else begin
                $display("Test Case For Sel = %d Failed , A = %d , B = %d  , Y_DUT = %d , Y_REF = %d at Time " , sel_tb , A_tb , B_tb , Y_DUT , Y_REF , $time);
                $stop;
            end


        end
    
    end
endmodule