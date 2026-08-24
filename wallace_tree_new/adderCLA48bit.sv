module adderCLA48bit(
	input [47:0] A, B,
	input C, 
	output [47:0] result, //thiet ke cho wallace nen chi can 48 bit
	output cf //bit 48
);
	wire unused;
	wire [15:0] Sum0, Sum1, Sum2;
	wire [2:0] P, G;
	wire C16, C32 , C48;
	assign result={Sum2[15:0], Sum1[15:0], Sum0[15:0]};
	assign C16=G[0]|
				 (P[0]&C);
	assign C32=G[1]|
				 (P[1]&(G[0]|
				 (P[0]&C)));
	assign C48=G[2]|
				 (P[2]&(G[1]|
				 (P[1]&(G[0]|
				 (P[0]&C)))));
	assign cf=C48;

   adderCLA16bit F0(.A(A[15:0]), .B(B[15:0]), .C(C), .result(Sum0),.Cf(unused), .GG(G[0]), .PG(P[0]));
	adderCLA16bit F1(.A(A[31:16]), .B(B[31:16]), .C(C16), .result(Sum1), .Cf(unused),  .GG(G[1]), .PG(P[1]) );
	adderCLA16bit F2(.A(A[47:32]), .B(B[47:32]), .C(C32), .result(Sum2), .Cf(unused),  .GG(G[2]), .PG(P[2]));
endmodule

module adderCLA24bit(
	input [23:0] A, B,
	input C,
	output [23:0] result,
	output Cf
);

	wire unused;
	wire [3:0] S0;
	wire [15:0] S1;
	wire [3:0] S2;
	wire C4, C20, C24;
	wire [2:0] P, G;
	assign Cf=C24;
	assign result={S2, S1, S0};
	assign C4=G[0]|
				 (P[0]&C);
	assign C20=G[1]|
				 (P[1]&(G[0]|
				 (P[0]&C)));
	assign C24=G[2]|
				 (P[2]&(G[1]|
				 (P[1]&(G[0]|
				 (P[0]&C)))));
	
	adderCLA4bit U0(.A(A[3:0]), .B(B[3:0]), .C(C), .result(S0), .Cf(unused), .GG(G[0]), .PG(P[0]));
	adderCLA16bit U1(.A(A[19:4]), .B(B[19:4]), .C(C4), .result(S1), .Cf(unused), .GG(G[1]), .PG(P[1]));
	adderCLA4bit U2(.A(A[23:20]), .B(B[23:20]), .C(C20), .result(S2), .Cf(unused), .GG(G[2]), .PG(P[2]));
endmodule
module adderCLA32bit(
    input  [31:0] A, B,
    input         C,
    output [31:0] result
);

wire [15:0] Sum1, Sum2;
wire C16;
wire P, G;

assign result = {Sum2, Sum1};

// Carry từ 16 bit thấp sang 16 bit cao
assign C16 = G | (P & C);

adderCLA16bit U0(
    .A(A[15:0]),
    .B(B[15:0]),
    .C(C),
    .result(Sum1),
    .Cf(),
    .GG(G),
    .PG(P)
);

adderCLA16bit U1(
    .A(A[31:16]),
    .B(B[31:16]),
    .C(C16),
    .result(Sum2),
    .Cf(),
    .GG(),
    .PG()
);

endmodule
			 
module adderCLA16bit(
	input [15:0] A, B,
	input C,
	output [15:0] result,
	output Cf, GG, PG
	//Cf bit thu 17 cua ket qua
);
	wire unused;
	wire [3:0] Sum0, Sum1, Sum2, Sum3;
	assign result={Sum3, Sum2, Sum1, Sum0};
	wire C4, C8, C12, C16;
	assign Cf=C16;
	wire [3:0] P, G;
	assign C4=G[0]|
				 (P[0]&C);
	assign C8=G[1]|
				 (P[1]&(G[0]|
				 (P[0]&C)));
	assign C12=G[2]|
				 (P[2]&(G[1]|
				 (P[1]&(G[0]|
				 (P[0]&C)))));
	assign C16=G[3]|
				 (P[3]&(G[2]|
				 (P[2]&(G[1]|
				 (P[1]&(G[0]|(P[0]&C)))))));
	// Group Propagate
	assign PG = P[3] & P[2] & P[1] & P[0];

	// Group Generate
	assign GG =
			G[3]
		 | (P[3] & G[2])
		 | (P[3] & P[2] & G[1])
		 | (P[3] & P[2] & P[1] & G[0]);

	adderCLA4bit F0(.A(A[3:0]), .B(B[3:0]), .C(C), .result(Sum0), .Cf(unused),.GG(G[0]), .PG(P[0]));
	adderCLA4bit F1(.A(A[7:4]), .B(B[7:4]), .C(C4), .result(Sum1), .Cf(unused),.GG(G[1]), .PG(P[1]));
	adderCLA4bit F2(.A(A[11:8]), .B(B[11:8]), .C(C8), .result(Sum2), .Cf(unused),.GG(G[2]), .PG(P[2]));
	adderCLA4bit F3(.A(A[15:12]), .B(B[15:12]), .C(C12),.result(Sum3), .Cf(unused),.GG(G[3]), .PG(P[3]));
	
endmodule
	
module adderCLA4bit(
	input [3:0] A, B, 
	input C,
	output [3:0] result,
	output Cf, GG, PG
);
	
	wire [3:0] G, P;
	wire [3:0] Cout;
	wire [3:0] Sum;
	
	assign result= Sum;
	assign Cf=Cout[3];
	assign G=A&B;
	assign P=A^B;
	//combination create carry for FA
	
	assign Cout[0]=G[0]|
						(P[0]&C);
	assign Cout[1]=G[1]|
						(P[1]&(G[0]|(P[0]&C)));
	assign Cout[2]=G[2]|
						(P[2]&(G[1]|
						(P[1]&(G[0]|(P[0]&C)))));
	assign Cout[3]=G[3]|
						(P[3]&(G[2]|
						(P[2]&(G[1]|
						(P[1]&(G[0]|(P[0]&C)))))));
	
	assign Sum[0]=P[0]^C;
	assign Sum[1]=P[1]^Cout[0];
	assign Sum[2]=P[2]^Cout[1];
	assign Sum[3]=P[3]^Cout[2];
	// Group Propagate
	assign PG = P[3] & P[2] & P[1] & P[0];

	// Group Generate
	assign GG =
			G[3]
		 | (P[3] & G[2])
		 | (P[3] & P[2] & G[1])
		 | (P[3] & P[2] & P[1] & G[0]);
endmodule
	