`timescale 1ns / 1ps

module not_gate_tb;

    reg a;
    wire y;
    integer errors;

    not_gate dut (
        .a(a),
        .y(y)
    );

    initial begin
        errors = 0;

        a = 0;
        #10;
        if (y !== 1'b1)
            errors = errors + 1;

        a = 1;
        #10;
        if (y !== 1'b0)
            errors = errors + 1;

        if (errors == 0)
            $display("PASS - All input combinations verified");
        else
            $display("FAIL - %0d errors detected", errors);

        $finish;
    end

endmodule