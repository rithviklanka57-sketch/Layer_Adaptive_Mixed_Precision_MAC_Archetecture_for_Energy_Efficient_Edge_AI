module mac_unit (
    input clk,
    input reset,
    input enable,
    input signed [3:0] a,
    input signed [3:0] b,
    output reg signed [31:0] acc
);

    wire signed [7:0] product;

    assign product = a * b;

    always @(posedge clk) begin
        if (reset)
            acc <= 0;
        else if (enable)
            acc <= acc + product;
    end

endmodule