module HA(
	input AH, BH,
	output SH, CH
	);
	
and G1(CH,AH,BH);
xor G2(SH,AH,BH);

endmodule 

module FA(
	input AF, BF, CinF,
	output SumF ,CoutF
	);
	
	wire s1F , c1F;
	wire s2F , c2F;
	
	assign SumF=s2F;
	HA A1(AF, BF, s1F, c1F);
	HA A2(CinF,s1F, s2F, c2F); 
	or A3(CoutF, c1F, c2F);
	
endmodule 