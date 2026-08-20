`timescale 1ns/1ps

module binary_calculator_tb;

    reg clk;
    reg reset;

    reg [2:0] operation;

    reg [7:0] A;
    reg [7:0] B;

    wire [7:0] result;

    wire carry;
    wire overflow;

    wire equal;
    wire greater;
    wire less;

    wire zero;


    // --------------------------------
    // DUT
    // --------------------------------

    binary_calculator DUT (

        .clk(clk),
        .reset(reset),

        .operation(operation),

        .A(A),
        .B(B),

        .result(result),

        .carry(carry),
        .overflow(overflow),

        .equal(equal),
        .greater(greater),
        .less(less),

        .zero(zero)

    );


    // --------------------------------
    // CLOCK
    // --------------------------------

    always #5 clk = ~clk;


    initial begin

        // --------------------------------
        // INITIAL VALUES
        // --------------------------------

        clk = 0;

        reset = 1;

        operation = 3'b000;

        A = 0;
        B = 0;


        // --------------------------------
        // RESET
        // --------------------------------

        #10;

        reset = 0;


        // =================================
        // TEST 1: ADDITION
        // 10 + 5 = 15
        // =================================

        A = 8'b00001010;
        B = 8'b00000101;

        operation = 3'b000;

        #10;

        $display("--------------------------------");
        $display("ADDITION");

        $display("A      = %b", A);
        $display("B      = %b", B);
        $display("Result = %b", result);

        $display("Decimal Result = %d", result);
        $display("Carry = %b", carry);


        // =================================
        // TEST 2: SUBTRACTION
        // 10 - 5 = 5
        // =================================

        A = 8'b00001010;
        B = 8'b00000101;

        operation = 3'b001;

        #10;

        $display("--------------------------------");
        $display("SUBTRACTION");

        $display("A      = %b", A);
        $display("B      = %b", B);
        $display("Result = %b", result);

        $display("Decimal Result = %d", result);
        $display("Borrow = %b", carry);


        // =================================
        // TEST 3: AND
        // =================================

        A = 8'b11001100;
        B = 8'b10101010;

        operation = 3'b010;

        #10;

        $display("--------------------------------");
        $display("AND");

        $display("A      = %b", A);
        $display("B      = %b", B);
        $display("Result = %b", result);


        // =================================
        // TEST 4: OR
        // =================================

        A = 8'b11001100;
        B = 8'b10101010;

        operation = 3'b011;

        #10;

        $display("--------------------------------");
        $display("OR");

        $display("A      = %b", A);
        $display("B      = %b", B);
        $display("Result = %b", result);


        // =================================
        // TEST 5: XOR
        // =================================

        A = 8'b11001100;
        B = 8'b10101010;

        operation = 3'b100;

        #10;

        $display("--------------------------------");
        $display("XOR");

        $display("A      = %b", A);
        $display("B      = %b", B);
        $display("Result = %b", result);


        // =================================
        // TEST 6: NOT
        // =================================

        A = 8'b00001111;

        B = 8'b00000000;

        operation = 3'b101;

        #10;

        $display("--------------------------------");
        $display("NOT A");

        $display("A      = %b", A);
        $display("Result = %b", result);


        // =================================
        // TEST 7: COMPARISON
        // A > B
        // =================================

        A = 8'd20;
        B = 8'd10;

        operation = 3'b110;

        #10;

        $display("--------------------------------");
        $display("COMPARISON");

        $display("A = %d", A);
        $display("B = %d", B);

        $display("Equal  = %b", equal);
        $display("Greater = %b", greater);
        $display("Less = %b", less);


        // =================================
        // TEST 8: EQUAL
        // =================================

        A = 8'd15;
        B = 8'd15;

        operation = 3'b110;

        #10;

        $display("--------------------------------");
        $display("EQUAL COMPARISON");

        $display("A = %d", A);
        $display("B = %d", B);

        $display("Equal = %b", equal);


        // =================================
        // TEST 9: CLEAR
        // =================================

        operation = 3'b111;

        #10;

        $display("--------------------------------");
        $display("CLEAR");

        $display("Result = %b", result);


        #10;

        $finish;

    end

endmodule

