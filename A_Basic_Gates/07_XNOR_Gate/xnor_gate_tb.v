`timescale 1ns / 1ps

module xnor_gate_tb;

    reg a, b;
    wire y;
    integer errors;

    xnor_gate dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        errors = 0;

        a = 0; b = 0;
        #10;
        if (y !== 1'b1)
            errors = errors + 1;

        a = 0; b = 1;
        #10;
        if (y !== 1'b0)
            errors = errors + 1;

        a = 1; b = 0;
        #10;
        if (y !== 1'b0)
            errors = errors + 1;

        a = 1; b = 1;
        #10;
        if (y !== 1'b1)
            errors = errors + 1;

        if (errors == 0)
            $display("PASS - All four input combinations verified");
        else
            $display("FAIL - %0d errors detected", errors);

        $finish;
    end

endmodule