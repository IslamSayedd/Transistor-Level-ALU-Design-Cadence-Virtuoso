module ALU_DUT( A , B , sel , Y );
    input signed [3:0] A , B ;
    input [3:0] sel;
    output reg signed [7:0] Y;
    reg signed [3:0] logic_output;
    reg signed [7:0] arith_output;
    always @(*) begin
        case (sel [2:0])

            3'b000: begin  //sel = 0
                arith_output = A+1;
                logic_output = ~A;
            end

            3'b001: begin //sel = 1
                arith_output = B+1;
                logic_output = ~B;
            end

            3'b010: begin //sel = 2
                arith_output = A;
                logic_output = A & B;
            end

            3'b011: begin //sel = 3
                arith_output = B;
                logic_output = A | B;
            end

            3'b100: begin //sel = 4
                arith_output = A - 1;
                logic_output = A ^ B;
            end

            3'b101: begin //sel = 5
                arith_output = A * B;
                logic_output = ~(A ^ B);
            end

            3'b110: begin //sel = 6
                arith_output = A + B;
                logic_output = ~(A & B);
            end

            3'b111: begin //sel = 7
                arith_output = A - B;
                logic_output = ~(A | B);
            end
            
            default: begin
                logic_output = 0;
                arith_output = 0;
            end

        endcase

        if ( ! sel[3] ) begin
            Y = arith_output;
        end else begin
            Y = { {4{logic_output[3]}} , logic_output };
        end
    
    end
endmodule