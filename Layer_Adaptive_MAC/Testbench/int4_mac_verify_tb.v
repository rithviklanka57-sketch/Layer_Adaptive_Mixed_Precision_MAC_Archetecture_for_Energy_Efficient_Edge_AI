
module int4_mac_verify_tb;

    reg clk;
    reg reset;
    reg enable;

    reg signed [3:0] a;
    reg signed [3:0] b;

    wire signed [31:0] acc;

    integer errors;

    int4_mac uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a(a),
        .b(b),
        .acc(acc)
    );

    always #5 clk = ~clk;

    task check_result;
        input integer expected;
        begin
            if (acc !== expected) begin
                $display("FAIL: Expected %0d, Got %0d",
                         expected, acc);
                errors = errors + 1;
            end
            else begin
                $display("PASS: ACC = %0d", acc);
            end
        end
    endtask

    task run_test;
        input integer av;
        input integer bv;
        input integer en;
        input integer rst;
        input integer expected;

        begin
            @(negedge clk);

            a = av;
            b = bv;
            enable = en;
            reset = rst;

            @(posedge clk);
            #1;

            check_result(expected);
        end
    endtask

    initial begin

        $dumpfile("mac_verify.vcd");
        $dumpvars(0, int4_mac_verify_tb);

        clk = 0;
        reset = 1;
        enable = 0;
        a = 0;
        b = 0;
        errors = 0;

        // Initial reset
        run_test(0, 0, 0, 1, 0);

        // Positive multiplication
        run_test(5, 3, 1, 0, 15);

        // Negative multiplication
        run_test(-3, 4, 1, 0, 3);

        // Negative multiplied by negative
        run_test(-5, -2, 1, 0, 13);

        // Enable disabled
        run_test(7, 7, 0, 0, 13);

        // Maximum positive product
        run_test(-8, -8, 1, 0, 77);

        // Reset has priority over enable
        run_test(7, 7, 1, 1, 0);

        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TESTS FAILED: %0d errors", errors);

        $finish;

    end

endmodule
