module dadda32x32(
	input [31:0] A, B,
	output [63:0] Result
	);
	
	wire [31:0] S0, S1, S2, S3;
	wire [47:0] S0_0, S1_0, S2_0, S3_0;
		
	wire [47:0] Sum1, Sum2, Sum3;
	assign Result={Sum3, S3[15:0]};
	assign S0_0={S0, 16'b0};
	assign S1_0={16'b0, S1};
	assign S2_0={16'b0, S2};
	assign S3_0={32'b0, S3[31:16]};

	//mult0
	//BHxAH
	dadda X0(B[31:16], A[31:16], S0);
	//mult1
	//BHxAL
	dadda X1(B[31:16], A[15:0], S1);
	//mult2
	//BLxAH
	dadda X2(B[15:0], A[31:16], S2);
	//mult3
	//BLxAL
	dadda X3(B[15:0], A[15:0], S3);
	
	
	adderCLA48bit add1(
    .A(S0_0),
    .B(S1_0),
    .C(1'b0),
    .result(Sum1),
    .cf()
);

adderCLA48bit add2(
    .A(S2_0),
    .B(S3_0),
    .C(1'b0),
    .result(Sum2),
    .cf()
);

adderCLA48bit adddone(
    .A(Sum1),
    .B(Sum2),
    .C(1'b0),
    .result(Sum3),
    .cf()
);
	
	endmodule
	