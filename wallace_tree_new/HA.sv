module HA(
	input AH, BH,
	output SH, CH
	);
	
and G1(CH,AH,BH);
xor G2(SH,AH,BH);

endmodule 