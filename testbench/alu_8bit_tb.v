// Code your testbench here
// or browse Examples

`timescale 1ns/1ps

module alu_8bit_tb;

reg [7:0] A;
reg [7:0] B;
reg [3:0] sel;

wire [7:0] result;
wire cout;
wire zero;
wire negative;
wire overflow;

// Instantiate the ALU
alu_8bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .cout(cout),
    .zero(zero),
    .negative(negative),
    .overflow(overflow)
);

// Task for checking ALU output
task check;
    input [7:0] a_in;
    input [7:0] b_in;
    input [3:0] op;
    input [7:0] exp_result;
    input exp_cout;
    input exp_zero;
    input exp_negative;
    input exp_overflow;

    begin
        A = a_in;
        B = b_in;
        sel = op;

        #10;

        if ({result, cout, zero, negative, overflow} !==
            {exp_result, exp_cout, exp_zero,
             exp_negative, exp_overflow}) begin

            $display("FAIL: A=%h B=%h SEL=%b",
                     A, B, sel);

            $display("Expected: R=%h C=%b Z=%b N=%b V=%b",
                     exp_result, exp_cout, exp_zero,
                     exp_negative, exp_overflow);

            $display("Actual:   R=%h C=%b Z=%b N=%b V=%b",
                     result, cout, zero, negative, overflow);

        end
        else begin
            $display("PASS: A=%h B=%h SEL=%b RESULT=%h",
                     A, B, sel, result);
        end
    end
endtask


initial begin

    $display("======================================");
    $display("       8-BIT ALU TESTBENCH");
    $display("======================================");

    // ADD
    check(8'h05, 8'h03, 4'b0000,
          8'h08, 0, 0, 0, 0);

    check(8'hFF, 8'h01, 4'b0000,
          8'h00, 1, 1, 0, 0);

    check(8'h7F, 8'h01, 4'b0000,
          8'h80, 0, 0, 1, 1);

    // SUB
    check(8'h09, 8'h04, 4'b0001,
          8'h05, 1, 0, 0, 0);

    check(8'h00, 8'h01, 4'b0001,
          8'hFF, 0, 0, 1, 0);

    check(8'h80, 8'h01, 4'b0001,
          8'h7F, 1, 0, 0, 1);

    // AND
    check(8'hF0, 8'h0F, 4'b0010,
          8'h00, 0, 1, 0, 0);

    // OR
    check(8'hF0, 8'h0F, 4'b0011,
          8'hFF, 0, 0, 1, 0);

    // XOR
    check(8'hAA, 8'hFF, 4'b0100,
          8'h55, 0, 0, 0, 0);

    // NOR
    check(8'hF0, 8'h0F, 4'b0101,
          8'h00, 0, 1, 0, 0);

    // NAND
    check(8'hFF, 8'hFF, 4'b0110,
          8'h00, 0, 1, 0, 0);

    // XNOR
    check(8'hAA, 8'hAA, 4'b0111,
          8'hFF, 0, 0, 1, 0);

    // NOT
    check(8'h55, 8'h00, 4'b1000,
          8'hAA, 0, 0, 1, 0);

    // SHIFT LEFT
    check(8'h81, 8'h00, 4'b1001,
          8'h02, 1, 0, 0, 0);

    // SHIFT RIGHT
    check(8'h81, 8'h00, 4'b1010,
          8'h40, 1, 0, 0, 0);

    // ROTATE LEFT
    check(8'h81, 8'h00, 4'b1011,
          8'h03, 1, 0, 0, 0);

    // ROTATE RIGHT
    check(8'h01, 8'h00, 4'b1100,
          8'h80, 1, 0, 1, 0);

    // INCREMENT
    check(8'h05, 8'h00, 4'b1101,
          8'h06, 0, 0, 0, 0);

    check(8'hFF, 8'h00, 4'b1101,
          8'h00, 1, 1, 0, 0);

    check(8'h7F, 8'h00, 4'b1101,
          8'h80, 0, 0, 1, 1);

    // DECREMENT
    check(8'h05, 8'h00, 4'b1110,
          8'h04, 1, 0, 0, 0);

    check(8'h00, 8'h00, 4'b1110,
          8'hFF, 0, 0, 1, 0);

    check(8'h80, 8'h00, 4'b1110,
          8'h7F, 1, 0, 0, 1);

    // PASS A
    check(8'hA5, 8'hFF, 4'b1111,
          8'hA5, 0, 0, 1, 0);

    $display("======================================");
    $display("       TESTBENCH COMPLETED");
    $display("======================================");

    $finish;

end

endmodule
