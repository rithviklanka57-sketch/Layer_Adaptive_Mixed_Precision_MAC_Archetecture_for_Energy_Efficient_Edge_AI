
module int4_mac_tb;

    reg clk;
    reg reset;
    reg enable;

    reg signed [3:0] a;
    reg signed [3:0] b;

    wire signed [31:0] acc;

    int4_mac uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a(a),
        .b(b),
        .acc(acc)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("mac_wave.vcd");
        $dumpvars(0, int4_mac_tb);

        clk = 0;
        reset = 1;
        enable = 0;
        a = 0;
        b = 0;

        #12 reset = 0;

        // Test 1: -3 * 4
        @(negedge clk);
        enable = 1;
        a = -3;
        b = 4;

        @(posedge clk);
        #1;
        $display("Test 1: ACC = %d", acc);

        // Test 2: 5 * 3
        @(negedge clk);
        a = 5;
        b = 3;

        @(posedge clk);
        #1;
        $display("Test 2: ACC = %d", acc);

        // Test 3: Enable disabled
        @(negedge clk);
        enable = 0;
        a = 7;
        b = 7;

        @(posedge clk);
        #1;
        $display("Test 3: ACC = %d", acc);

        // Test 4: Reset
        @(negedge clk);
        reset = 1;

        @(posedge clk);
        #1;
        $display("Test 4: ACC = %d", acc);

        $finish;

    end

endmodule
