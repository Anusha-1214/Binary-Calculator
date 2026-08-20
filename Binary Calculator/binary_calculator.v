module binary_calculator (
    input clk,
    input reset,

    // Operation selection
    // 000 = Addition
    // 001 = Subtraction
    // 010 = AND
    // 011 = OR
    // 100 = XOR
    // 101 = NOT A
    // 110 = Compare
    input [2:0] operation,

    // Two 8-bit binary inputs
    input [7:0] A,
    input [7:0] B,

    // Outputs
    output reg [7:0] result,
    output reg carry,
    output reg overflow,
    output reg equal,
    output reg greater,
    output reg less,
    output reg zero
);

    always @(posedge clk or posedge reset) begin

        if (reset) begin

            result <= 8'd0;
            carry <= 1'b0;
            overflow <= 1'b0;

            equal <= 1'b0;
            greater <= 1'b0;
            less <= 1'b0;

            zero <= 1'b1;

        end

        else begin

            // Default values
            carry <= 1'b0;
            overflow <= 1'b0;

            equal <= 1'b0;
            greater <= 1'b0;
            less <= 1'b0;

            case (operation)

                // --------------------------------
                // 000: ADDITION
                // --------------------------------

                3'b000: begin

                    {carry, result} <= A + B;

                    // Signed overflow detection
                    overflow <=
                        (~(A[7] ^ B[7])) &
                        (A[7] ^ result[7]);

                end


                // --------------------------------
                // 001: SUBTRACTION
                // --------------------------------

                3'b001: begin

                    result <= A - B;

                    // Borrow indication
                    if (A < B)
                        carry <= 1'b1;

                    // Signed overflow detection
                    overflow <=
                        (A[7] ^ B[7]) &
                        (A[7] ^ result[7]);

                end


                // --------------------------------
                // 010: AND
                // --------------------------------

                3'b010: begin

                    result <= A & B;

                end


                // --------------------------------
                // 011: OR
                // --------------------------------

                3'b011: begin

                    result <= A | B;

                end


                // --------------------------------
                // 100: XOR
                // --------------------------------

                3'b100: begin

                    result <= A ^ B;

                end


                // --------------------------------
                // 101: NOT A
                // --------------------------------

                3'b101: begin

                    result <= ~A;

                end


                // --------------------------------
                // 110: COMPARISON
                // --------------------------------

                3'b110: begin

                    result <= 8'd0;

                    if (A == B)
                        equal <= 1'b1;

                    else if (A > B)
                        greater <= 1'b1;

                    else
                        less <= 1'b1;

                end


                // --------------------------------
                // 111: CLEAR
                // --------------------------------

                3'b111: begin

                    result <= 8'd0;

                end


                default: begin

                    result <= 8'd0;

                end

            endcase

            // Zero detection
            if (result == 8'd0)
                zero <= 1'b1;
            else
                zero <= 1'b0;

        end

    end

endmodule
