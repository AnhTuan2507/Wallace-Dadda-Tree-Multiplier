module wallace32x32_ff(
    input         clk,
    input         rst,
    input  [31:0] A,
    input  [31:0] B,
    output reg [63:0] Result
);

    //==========================
    // Stage 1: Input Registers
    //==========================
    reg [31:0] A_reg;
    reg [31:0] B_reg;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            A_reg <= 32'd0;
            B_reg <= 32'd0;
        end
        else begin
            A_reg <= A;
            B_reg <= B;
        end
    end

    //==========================
    // Wallace Multiplier
    //==========================
    wire [63:0] Result_wire;

    wallace32x32 U0 (
        .A(A_reg),
        .B(B_reg),
        .Result(Result_wire)
    );

    //==========================
    // Stage 2: Output Register
    //==========================
    always @(posedge clk or posedge rst) begin
        if (rst)
            Result <= 64'd0;
        else
            Result <= Result_wire;
    end

endmodule
