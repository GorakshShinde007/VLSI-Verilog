`timescale 1ns / 1ps

module tri_state_buffer_tb;

    reg a, en;
    wire y;
    integer errors;

    tri_state_buffer dut (
        .a(a),
        .en(en),
        .y(y)
    );

    initial begin
        errors = 0;

        a = 0; en = 0;
        #10;
        if (y !== 1'bz)
            errors = errors + 1;

        a = 0; en = 1;
        #10;
        if (y !== 1'b0)
            errors = errors + 1;

        a = 1; en = 0;
        #10;
        if (y !== 1'bz)
            errors = errors + 1;

        a = 1; en = 1;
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