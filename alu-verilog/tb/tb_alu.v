`timescale 1ns/1ps
module tb_alu;
    reg [7:0] a, b, exp;
    reg [2:0] op;
    wire [7:0] y;
    wire carry, zero;
    reg expc;
    integer i, errors = 0;
    alu dut (.a(a), .b(b), .op(op), .y(y), .carry(carry), .zero(zero));
    initial begin
        for (i = 0; i < 1000; i = i + 1) begin
            a = $random; b = $random; op = i % 8; #1;
            expc = 0;
            case (op)
                0: {expc, exp} = a + b;
                1: begin exp = a - b; expc = (a < b); end
                2: exp = a & b;
                3: exp = a | b;
                4: exp = a ^ b;
                5: exp = ~a;
                6: exp = a * 2;
                7: exp = a / 2;
            endcase
            if (y !== exp || carry !== expc || zero !== (exp == 0)) errors = errors + 1;
        end
        if (errors == 0) $display("PASS"); else $display("FAIL: %0d", errors);
        $finish;
    end
endmodule
