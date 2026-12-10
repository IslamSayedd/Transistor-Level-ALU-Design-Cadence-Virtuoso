module ALU_REF( clk , rst , A , B , sel , Y );
    parameter N1=4;
    parameter N2=8;
    input clk;
    input rst;
    input signed [N1-1:0] A , B ;
    input [3:0] sel;
    output reg signed [N2-1:0] Y;
    reg signed [N1-1:0] logic_output;
    reg signed [N2-1:0] arith_output;

    always @(posedge clk) begin
        if (rst) begin
            logic_output <= 0;
            arith_output <= 0;
            Y <= 0;
        end else begin
            if(sel == 4'b0000) begin  //sel = 0
                    arith_output <= A+1;
                end

            else if(sel == 4'b0001) begin //sel = 1
                    arith_output <= B+1;
                end

            else if(sel == 4'b0010) begin //sel = 2
                    arith_output <= A;
                end

            else if(sel == 4'b0011) begin //sel = 3
                    arith_output <= B;
                end

            else if(sel == 4'b0100) begin //sel = 4
                    arith_output <= A - 1;
                end

            else if(sel == 4'b0101) begin //sel = 5
                    arith_output <= A * B;
                end

            else if(sel == 4'b0110) begin //sel = 6
                    arith_output <= A + B;
                end

            else if(sel == 4'b0111) begin //sel = 7
                    arith_output <= A - B;
                end

            else if(sel == 4'b1000) begin //sel = 8
                    logic_output <= ~A;
                end

            else if(sel == 4'b1001) begin //sel = 9
                    logic_output <= ~B;
                end

            else if(sel == 4'b1010) begin //sel = 10
                    logic_output <= A & B;
                end

            else if(sel == 4'b1011) begin //sel = 11
                    logic_output <= A | B;
                end

            else if(sel == 4'b1100) begin //sel = 12
                    logic_output <= A ^ B;
                end

            else if(sel == 4'b1101) begin //sel = 13
                    logic_output <= ~(A ^ B);
                end

            else if(sel == 4'b1110) begin //sel = 14
                    logic_output <= ~(A & B);
                end

            else begin //sel = 15
                    logic_output <= ~(A | B);
                end


            if (sel <= 4'd7) begin
                Y <= arith_output;
            end else begin
                Y <= { {4{logic_output[3]}} , logic_output }; //Logic_op is only 4 bits while Y is 8 >> we need to sign extend correctly
            end
        end
        
    end
endmodule