module int4_mac (
    input clk,
    input reset,
    input enable,

    input signed [3:0] a,
    input signed [3:0] b,

    output reg signed [31:0] acc
);

    wire signed [7:0] a_extended;
    wire signed [7:0] b_extended;
    wire signed [7:0] product;

    assign a_extended = {{4{a[3]}}, a};
    assign b_extended = {{4{b[3]}}, b};

    assign product = a_extended * b_extended;

    always @(posedge clk) begin
        if (reset)
            acc <= 32'sd0;
        else if (enable)
            acc <= acc + product;
    end

endmodule
