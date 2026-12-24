// Combinational ALU
module alu #(parameter W = 8)(
    input  wire [W-1:0] a, b,
    input  wire [2:0]   op,
    output reg  [W-1:0] y,
    output reg          carry,   // carry on ADD, borrow on SUB
    output wire         zero
);
    always @(*) begin
        carry = 1'b0;
        case (op)
            3'd0: {carry, y} = a + b;
            3'd1: {carry, y} = a - b;
            3'd2: y = a & b;
            3'd3: y = a | b;
            3'd4: y = a ^ b;
            3'd5: y = ~a;
            3'd6: y = a << 1;
            default: y = a >> 1;
        endcase
    end
    assign zero = (y == 0);
endmodule
