`timescale 1ns / 1ps

module or_gate_tb;

    reg a, b;
    wire y;
    integer errors;

    or_gate dut (.a(a), .b(b), .y(y));

    task check;
        input [1:0] stimulus;
        input expected;
        begin
            {a, b} = stimulus;
            #10;
            if (y !== expected) begin
                errors = errors + 1;
                $display("FAIL a=%b b=%b expected=%b actual=%b", a, b, expected, y);
            end
        end
    endtask

    initial begin
        errors = 0;
        check(2'b00, 1'b0);
        check(2'b01, 1'b1);
        check(2'b10, 1'b1);
        check(2'b11, 1'b1);
        if (errors == 0)
            $display("PASS - all four inputs verified");
        else
            $display("FAIL - %0d errors", errors);
        $finish;
    end

endmodule
