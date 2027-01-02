`timescale 1ns / 1ps

module full_adder_tb;

    reg a, b, cin;
    wire sum, cout;
    integer errors;

    full_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        errors = 0;

        a = 0; b = 0; cin = 0;
        #10;
        if ({cout, sum} !== 2'b00)
            errors = errors + 1;

        a = 0; b = 0; cin = 1;
        #10;
        if ({cout, sum} !== 2'b01)
            errors = errors + 1;

        a = 0; b = 1; cin = 0;
        #10;
        if ({cout, sum} !== 2'b01)
            errors = errors + 1;

        a = 0; b = 1; cin = 1;
        #10;
        if ({cout, sum} !== 2'b10)
            errors = errors + 1;

        a = 1; b = 0; cin = 0;
        #10;
        if ({cout, sum} !== 2'b01)
            errors = errors + 1;

        a = 1; b = 0; cin = 1;
        #10;
        if ({cout, sum} !== 2'b10)
            errors = errors + 1;

        a = 1; b = 1; cin = 0;
        #10;
        if ({cout, sum} !== 2'b10)
            errors = errors + 1;

        a = 1; b = 1; cin = 1;
        #10;
        if ({cout, sum} !== 2'b11)
            errors = errors + 1;

        if (errors == 0)
            $display("PASS - All eight input combinations verified");
        else
            $display("FAIL - %0d errors detected", errors);

        $finish;
    end

endmodule