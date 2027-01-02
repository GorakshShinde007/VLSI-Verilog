`timescale 1ns / 1ps

module half_adder_tb;

    reg a, b;
    wire sum, carry;
    integer errors;

    half_adder dut (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    initial begin
        errors = 0;

        a = 0; b = 0;
        #10;
        if ({carry, sum} !== 2'b00)
            errors = errors + 1;

        a = 0; b = 1;
        #10;
        if ({carry, sum} !== 2'b01)
            errors = errors + 1;

        a = 1; b = 0;
        #10;
        if ({carry, sum} !== 2'b01)
            errors = errors + 1;

        a = 1; b = 1;
        #10;
        if ({carry, sum} !== 2'b10)
            errors = errors + 1;

        if (errors == 0)
            $display("PASS - All four input combinations verified");
        else
            $display("FAIL - %0d errors detected", errors);

        $finish;
    end

endmodule