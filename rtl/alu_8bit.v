// Code your design here

module alu_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] sel,

    output reg [7:0] result,

    output reg cout,
    output reg zero,
    output reg negative,
    output reg overflow
);

reg [8:0] temp;

always @(*) begin

    // Default values
    result   = 8'b00000000;
    cout     = 1'b0;
    overflow = 1'b0;
    temp     = 9'b000000000;

    case (sel)

        // 0000: Addition
        4'b0000: begin
            temp = {1'b0, A} + {1'b0, B};
            result = temp[7:0];
            cout = temp[8];
            overflow = (~(A[7] ^ B[7])) &
                       (result[7] ^ A[7]);
        end

        // 0001: Subtraction
        4'b0001: begin
            temp = {1'b0, A} - {1'b0, B};
            result = temp[7:0];
            cout = (A >= B);
            overflow = (A[7] ^ B[7]) &
                       (result[7] ^ A[7]);
        end

        // 0010: AND
        4'b0010: result = A & B;

        // 0011: OR
        4'b0011: result = A | B;

        // 0100: XOR
        4'b0100: result = A ^ B;

        // 0101: NOR
        4'b0101: result = ~(A | B);

        // 0110: NAND
        4'b0110: result = ~(A & B);

        // 0111: XNOR
        4'b0111: result = ~(A ^ B);

        // 1000: NOT
        4'b1000: result = ~A;

        // 1001: Shift Left
        4'b1001: begin
            result = A << 1;
            cout = A[7];
        end

        // 1010: Shift Right
        4'b1010: begin
            result = A >> 1;
            cout = A[0];
        end

        // 1011: Rotate Left
        4'b1011: begin
            result = {A[6:0], A[7]};
            cout = A[7];
        end

        // 1100: Rotate Right
        4'b1100: begin
            result = {A[0], A[7:1]};
            cout = A[0];
        end

        // 1101: Increment
        4'b1101: begin
            temp = {1'b0, A} + 9'd1;
            result = temp[7:0];
            cout = temp[8];
            overflow = (A == 8'h7F);
        end

        // 1110: Decrement
        4'b1110: begin
            temp = {1'b0, A} - 9'd1;
            result = temp[7:0];
            cout = (A != 8'h00);
            overflow = (A == 8'h80);
        end

        // 1111: Pass A
        4'b1111: result = A;

        default: result = 8'b00000000;

    endcase

    // Status flag generation
    zero = (result == 8'b00000000);
    negative = result[7];

end

endmodule
