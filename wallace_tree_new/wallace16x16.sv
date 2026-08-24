module wallace16x16(
	input [15:0] A, B,
	output [31:0] Result

);
	

	wire [15:0][15:0] p ; // Hoặc wire p [0:15][0:15];
	
	genvar i, j;
	
	generate 
		for(i=0; i<16; i++) begin : ROW
			for(j=0; j<16; j++) begin : COLLUM
				assign p[i][j]=B[i]&A[j];
			end 
		end 
	endgenerate
	wire [1:0] sh0, sh1, sh2, sh3, sh4;
	wire [13:0] sf0, sf1, sf2, sf3, sf4;
	wire [1:0] ch0, ch1, ch2, ch3, ch4;
	wire [13:0] cf0, cf1, cf2, cf3, cf4;
	wire [1:0] sh5, sh7, ch5, ch7;
	wire [4:0] sh6, ch6;
	wire [14:0] sf5, cf5, sf7, cf7;
	wire [12:0] sf6, cf6;
	wire[3:0] sh8, ch8;
	wire[13:0] sf8, cf8;
	wire [5:0] sh9, ch9;
	wire [12:0] sf9, cf9;
	wire [4:0] shx, chx;
	wire [14:0] sfx, cfx;
	wire [1:0] shy, chy;
	wire [14:0] sfy, cfy;
	wire [8:0] shz, chz;
	wire [14:0] sfz, cfz;
	wire [9:0] shw, chw;
	wire [14:0] sfw, cfw;
	/*wire [1:0] shu, chu;
	wire [22:0] sfu, cfu;
	
	assign Result={shu[1], sfu[22:19],sfu[18],sfu[17:0], shu[0], shw[0], shz[0], shx[0], sh8[0], sh5[0], sh0[0], p[0][0]};*/
	
	//stage1
	//pp0+1+2 , pp3+4+5 , pp6+7+8 , pp9+10+11 , pp12+13+14 , p15
	//pp0+1+2
	HA HA0_0(p[0][1],  p[1][0],  sh0[0],  ch0[0]); //col1
	FA FA0_0(p[0][2],  p[1][1],  p[2][0],  sf0[0],  cf0[0]); //col2
	FA FA0_1(p[0][3],  p[1][2],  p[2][1],  sf0[1],  cf0[1]); //col3
	FA FA0_2(p[0][4],  p[1][3],  p[2][2],  sf0[2],  cf0[2]); //col4
	FA FA0_3(p[0][5],  p[1][4],  p[2][3],  sf0[3],  cf0[3]); //col5
	FA FA0_4(p[0][6],  p[1][5],  p[2][4],  sf0[4],  cf0[4]); //col6
	FA FA0_5(p[0][7],  p[1][6],  p[2][5],  sf0[5],  cf0[5]); //col7
	FA FA0_6(p[0][8],  p[1][7],  p[2][6],  sf0[6],  cf0[6]); //col8
	FA FA0_7(p[0][9],  p[1][8],  p[2][7],  sf0[7],  cf0[7]); //col9
	FA FA0_8(p[0][10], p[1][9],  p[2][8],  sf0[8],  cf0[8]); //col10
	FA FA0_9(p[0][11], p[1][10], p[2][9],  sf0[9],  cf0[9]); //col11
	FA FA0_10(p[0][12], p[1][11], p[2][10], sf0[10], cf0[10]); //col12
	FA FA0_11(p[0][13], p[1][12], p[2][11], sf0[11], cf0[11]); //col13
	FA FA0_12(p[0][14], p[1][13], p[2][12], sf0[12], cf0[12]); //col14
	FA FA0_13(p[0][15], p[1][14], p[2][13], sf0[13], cf0[13]); //col15
	HA HA0_1(p[1][15], p[2][14], sh0[1], ch0[1]); //col16
	//col1=p00 col17=p215

	HA HA1_0(p[3][1],  p[4][0],  sh1[0],  ch1[0]);  //col1
	FA FA1_0(p[3][2],  p[4][1],  p[5][0],  sf1[0],  cf1[0]);  //col2
	FA FA1_1(p[3][3],  p[4][2],  p[5][1],  sf1[1],  cf1[1]);  //col3
	FA FA1_2(p[3][4],  p[4][3],  p[5][2],  sf1[2],  cf1[2]);  //col4
	FA FA1_3(p[3][5],  p[4][4],  p[5][3],  sf1[3],  cf1[3]);  //col5
	FA FA1_4(p[3][6],  p[4][5],  p[5][4],  sf1[4],  cf1[4]);  //col6
	FA FA1_5(p[3][7],  p[4][6],  p[5][5],  sf1[5],  cf1[5]);  //col7
	FA FA1_6(p[3][8],  p[4][7],  p[5][6],  sf1[6],  cf1[6]);  //col8
	FA FA1_7(p[3][9],  p[4][8],  p[5][7],  sf1[7],  cf1[7]);  //col9
	FA FA1_8(p[3][10], p[4][9],  p[5][8],  sf1[8],  cf1[8]);  //col10
	FA FA1_9(p[3][11], p[4][10], p[5][9],  sf1[9],  cf1[9]);  //col11
	FA FA1_10(p[3][12], p[4][11], p[5][10], sf1[10], cf1[10]); //col12
	FA FA1_11(p[3][13], p[4][12], p[5][11], sf1[11], cf1[11]); //col13
	FA FA1_12(p[3][14], p[4][13], p[5][12], sf1[12], cf1[12]); //col14
	FA FA1_13(p[3][15], p[4][14], p[5][13], sf1[13], cf1[13]); //col15
	HA HA1_3(p[4][15], p[5][14], sh1[1], ch1[1]); //col16
	//p 3 0 , p5 15
	HA HA2_0(p[6][1],  p[7][0],  sh2[0],  ch2[0]);   // col1
	FA FA2_0(p[6][2],  p[7][1],  p[8][0],  sf2[0],  cf2[0]);   // col2
	FA FA2_1(p[6][3],  p[7][2],  p[8][1],  sf2[1],  cf2[1]);   // col3
	FA FA2_2(p[6][4],  p[7][3],  p[8][2],  sf2[2],  cf2[2]);   // col4
	FA FA2_3(p[6][5],  p[7][4],  p[8][3],  sf2[3],  cf2[3]);   // col5
	FA FA2_4(p[6][6],  p[7][5],  p[8][4],  sf2[4],  cf2[4]);   // col6
	FA FA2_5(p[6][7],  p[7][6],  p[8][5],  sf2[5],  cf2[5]);   // col7
	FA FA2_6(p[6][8],  p[7][7],  p[8][6],  sf2[6],  cf2[6]);   // col8
	FA FA2_7(p[6][9],  p[7][8],  p[8][7],  sf2[7],  cf2[7]);   // col9
	FA FA2_8(p[6][10], p[7][9],  p[8][8],  sf2[8],  cf2[8]);   // col10
	FA FA2_9(p[6][11], p[7][10], p[8][9],  sf2[9],  cf2[9]);   // col11
	FA FA2_10(p[6][12], p[7][11], p[8][10], sf2[10], cf2[10]); // col12
	FA FA2_11(p[6][13], p[7][12], p[8][11], sf2[11], cf2[11]); // col13
	FA FA2_12(p[6][14], p[7][13], p[8][12], sf2[12], cf2[12]); // col14
	FA FA2_13(p[6][15], p[7][14], p[8][13], sf2[13], cf2[13]); // col15
	HA HA2_1(p[7][15], p[8][14], sh2[1], ch2[1]);              // col16
	//pp 6 0 , pp 8 15 
	
	HA HA3_0(p[9][1],  p[10][0],  sh3[0],  ch3[0]); //col1
	FA FA3_0(p[9][2],  p[10][1],  p[11][0],  sf3[0],  cf3[0]); //col2
	FA FA3_1(p[9][3],  p[10][2],  p[11][1],  sf3[1],  cf3[1]); //col3
	FA FA3_2(p[9][4],  p[10][3],  p[11][2],  sf3[2],  cf3[2]); //col4
	FA FA3_3(p[9][5],  p[10][4],  p[11][3],  sf3[3],  cf3[3]); //col5
	FA FA3_4(p[9][6],  p[10][5],  p[11][4],  sf3[4],  cf3[4]); //col6
	FA FA3_5(p[9][7],  p[10][6],  p[11][5],  sf3[5],  cf3[5]); //col7
	FA FA3_6(p[9][8],  p[10][7],  p[11][6],  sf3[6],  cf3[6]); //col8
	FA FA3_7(p[9][9],  p[10][8],  p[11][7],  sf3[7],  cf3[7]); //col9
	FA FA3_8(p[9][10], p[10][9],  p[11][8],  sf3[8],  cf3[8]); //col10
	FA FA3_9(p[9][11], p[10][10], p[11][9],  sf3[9],  cf3[9]); //col11
	FA FA3_10(p[9][12], p[10][11], p[11][10], sf3[10], cf3[10]); //col12
	FA FA3_11(p[9][13], p[10][12], p[11][11], sf3[11], cf3[11]); //col13
	FA FA3_12(p[9][14], p[10][13], p[11][12], sf3[12], cf3[12]); //col14
	FA FA3_13(p[9][15], p[10][14], p[11][13], sf3[13], cf3[13]); //col15
	HA HA3_1(p[10][15], p[11][14], sh3[1], ch3[1]); //col16
	//pp 9 0 , pp 11 15 
	
	HA HA4_0(p[12][1],  p[13][0],  sh4[0],  ch4[0]); //col1
	FA FA4_0(p[12][2],  p[13][1],  p[14][0],  sf4[0],  cf4[0]); //col2
	FA FA4_1(p[12][3],  p[13][2],  p[14][1],  sf4[1],  cf4[1]); //col3
	FA FA4_2(p[12][4],  p[13][3],  p[14][2],  sf4[2],  cf4[2]); //col4
	FA FA4_3(p[12][5],  p[13][4],  p[14][3],  sf4[3],  cf4[3]); //col5
	FA FA4_4(p[12][6],  p[13][5],  p[14][4],  sf4[4],  cf4[4]); //col6
	FA FA4_5(p[12][7],  p[13][6],  p[14][5],  sf4[5],  cf4[5]); //col7
	FA FA4_6(p[12][8],  p[13][7],  p[14][6],  sf4[6],  cf4[6]); //col8
	FA FA4_7(p[12][9],  p[13][8],  p[14][7],  sf4[7],  cf4[7]); //col9
	FA FA4_8(p[12][10], p[13][9],  p[14][8],  sf4[8],  cf4[8]); //col10
	FA FA4_9(p[12][11], p[13][10], p[14][9],  sf4[9],  cf4[9]); //col11
	FA FA4_10(p[12][12], p[13][11], p[14][10], sf4[10], cf4[10]); //col12
	FA FA4_11(p[12][13], p[13][12], p[14][11], sf4[11], cf4[11]); //col13
	FA FA4_12(p[12][14], p[13][13], p[14][12], sf4[12], cf4[12]); //col14
	FA FA4_13(p[12][15], p[13][14], p[14][13], sf4[13], cf4[13]); //col15
	HA HA4_1(p[13][15], p[14][14], sh4[1], ch4[1]); //col16
	//pp 12 0 , pp 14 15 
	
/*stage 2
s0+c0+s1, c1+s2+c2, S3+c3+s4, du c4 pp15
*/
/*wire [0:1] sh0, sh1, sh2, sh3, sh4;
	wire [0:13] sf0, sf1, sf2, sf3, sf4;
	wire [0:1] ch0, ch1, ch2, ch3, ch4;
	wire [0:13] cf0, cf1, cf2, cf3, cf4;*/
	
	HA HA5_0(sf0[0], ch0[0], sh5[0], ch5[0]);
	
	FA FA5_0(sf0[1], cf0[0], p[3][0], sf5[0], cf5[0]);
	FA FA5_1(sf0[2], cf0[1], sh1[0], sf5[1], cf5[1]);
	FA FA5_2(sf0[3], cf0[2], sf1[0], sf5[2], cf5[2]);
	FA FA5_3(sf0[4], cf0[3], sf1[1], sf5[3], cf5[3]);
	FA FA5_4(sf0[5], cf0[4], sf1[2], sf5[4], cf5[4]);
	FA FA5_5(sf0[6], cf0[5], sf1[3], sf5[5], cf5[5]);
	FA FA5_6(sf0[7], cf0[6], sf1[4], sf5[6], cf5[6]);
	FA FA5_7(sf0[8], cf0[7], sf1[5], sf5[7], cf5[7]);
	FA FA5_8(sf0[9], cf0[8], sf1[6], sf5[8], cf5[8]);
	FA FA5_9(sf0[10], cf0[9], sf1[7], sf5[9], cf5[9]);
	FA FA5_10(sf0[11], cf0[10], sf1[8], sf5[10], cf5[10]);
	FA FA5_11(sf0[12], cf0[11], sf1[9], sf5[11], cf5[11]);
	FA FA5_12(sf0[13], cf0[12], sf1[10], sf5[12], cf5[12]);
	FA FA5_13(sh0[1], cf0[13], sf1[11], sf5[13], cf5[13]);
	FA FA5_14(p[2][15], ch0[1],sf1[12], sf5[14], cf5[14]);
	//c1 s2 c2
	HA HA6_0(cf1[0], p[6][0], sh6[0], ch6[0]);
	HA HA6_1(cf1[1], sh2[0], sh6[1], ch6[1]);
	FA FA6_0(cf1[2], sf2[0], ch2[0], sf6[0], cf6[0]);
	FA FA6_1(cf1[3], sf2[1], cf2[0], sf6[1], cf6[1]);
	FA FA6_2(cf1[4], sf2[2], cf2[1], sf6[2], cf6[2]);
	FA FA6_3(cf1[5], sf2[3], cf2[2], sf6[3], cf6[3]);
	FA FA6_4(cf1[6], sf2[4], cf2[3], sf6[4], cf6[4]);
	FA FA6_5(cf1[7], sf2[5], cf2[4], sf6[5], cf6[5]);
	FA FA6_6(cf1[8], sf2[6], cf2[5], sf6[6], cf6[6]);
	FA FA6_7(cf1[9], sf2[7], cf2[6], sf6[7], cf6[7]);
	FA FA6_8(cf1[10], sf2[8], cf2[7], sf6[8], cf6[8]);
	FA FA6_9(cf1[11], sf2[9], cf2[8], sf6[9], cf6[9]);
	FA FA6_10(cf1[12], sf2[10], cf2[9], sf6[10], cf6[10]);
	FA FA6_11(cf1[13], sf2[11], cf2[10], sf6[11], cf6[11]);
	FA FA6_12(ch1[1], sf2[12], cf2[11], sf6[12], cf6[12]);
	
	HA HA6_2(sf2[13], cf2[12], sh6[2], ch6[2]);
	HA HA6_3(sh2[1], cf2[13], sh6[3], ch6[3]);
	HA HA6_4(p[8][15], ch2[1], sh6[4], ch6[4]);
	
	//s3+c3+s4
	HA HA7_0(sf3[0], ch3[0], sh7[0], ch7[0]);
	FA FA7_0(sf3[1], cf3[0], p[12][0], sf7[0], cf7[0]);
	FA FA7_1(sf3[2], cf3[1], sh4[0], sf7[1], cf7[1]);
	FA FA7_2(sf3[3], cf3[2], sf4[0], sf7[2], cf7[2]);
	FA FA7_3(sf3[4], cf3[3], sf4[1], sf7[3], cf7[3]);
	FA FA7_4(sf3[5], cf3[4], sf4[2], sf7[4], cf7[4]);
	FA FA7_5(sf3[6], cf3[5], sf4[3], sf7[5], cf7[5]);
	FA FA7_6(sf3[7], cf3[6], sf4[4], sf7[6], cf7[6]);
	FA FA7_7(sf3[8], cf3[7], sf4[5], sf7[7], cf7[7]);
	FA FA7_8(sf3[9], cf3[8], sf4[6], sf7[8], cf7[8]);
	FA FA7_9(sf3[10], cf3[9], sf4[7], sf7[9], cf7[9]);
	FA FA7_10(sf3[11], cf3[10], sf4[8], sf7[10], cf7[10]);
	FA FA7_11(sf3[12], cf3[11], sf4[9], sf7[11], cf7[11]);
	FA FA7_12(sf3[13], cf3[12], sf4[10], sf7[12], cf7[12]);
	FA FA7_13(sh3[1], cf3[13], sf4[11], sf7[13], cf7[13]);
	FA FA7_14(p[11][15], ch3[1],sf4[12], sf7[14], cf7[14]);
	
	//done stage2
	
	//stage 3
	
	HA HA8_0(sf5[0], ch5[0], sh8[0], ch8[0]);
	HA HA8_1(sf5[1], cf5[0], sh8[1], ch8[1]);
	
	FA FA8_0(sf5[2], cf5[1], ch1[0], sf8[0], cf8[0]);
	FA FA8_1(sf5[3], cf5[2], sh6[0], sf8[1], cf8[1]);
	FA FA8_2(sf5[4], cf5[3], sh6[1], sf8[2], cf8[2]);
	FA FA8_3(sf5[5], cf5[4], sf6[0], sf8[3], cf8[3]);
	FA FA8_4(sf5[6], cf5[5], sf6[1], sf8[4], cf8[4]);
	FA FA8_5(sf5[7], cf5[6], sf6[2], sf8[5], cf8[5]);
	FA FA8_6(sf5[8], cf5[7], sf6[3], sf8[6], cf8[6]);
	FA FA8_7(sf5[9], cf5[8], sf6[4], sf8[7], cf8[7]);
	FA FA8_8(sf5[10], cf5[9], sf6[5], sf8[8], cf8[8]);
	FA FA8_9(sf5[11], cf5[10], sf6[6], sf8[9], cf8[9]);
	FA FA8_10(sf5[12], cf5[11], sf6[7], sf8[10], cf8[10]);
	FA FA8_11(sf5[13], cf5[12], sf6[8], sf8[11], cf8[11]);
	FA FA8_12(sf5[14], cf5[13], sf6[9], sf8[12], cf8[12]);
	FA FA8_13(sf1[13], cf5[14], sf6[10], sf8[13], cf8[13]);
	
	HA HA8_2(sh1[1], sf6[11], sh8[2], ch8[2]);
	HA HA8_3(p[5][15], sf6[12], sh8[3], ch8[3]);
	
	
	HA HA9_0(cf6[0], p[9][0], sh9[0], ch9[0]);
	HA HA9_1(cf6[1], sh3[0], sh9[1], ch9[1]);
	HA HA9_2(cf6[2], sh7[0], sh9[2], ch9[2]);

	FA FA9_0(cf6[3], sf7[0], ch7[0], sf9[0], cf9[0]);
	FA FA9_1 (cf6[4],  sf7[1],  cf7[0],  sf9[1],  cf9[1]);
	FA FA9_2 (cf6[5],  sf7[2],  cf7[1],  sf9[2],  cf9[2]);
	FA FA9_3 (cf6[6],  sf7[3],  cf7[2],  sf9[3],  cf9[3]);
	FA FA9_4 (cf6[7],  sf7[4],  cf7[3],  sf9[4],  cf9[4]);
	FA FA9_5 (cf6[8],  sf7[5],  cf7[4],  sf9[5],  cf9[5]);
	FA FA9_6 (cf6[9],  sf7[6],  cf7[5],  sf9[6],  cf9[6]);
	FA FA9_7 (cf6[10], sf7[7],  cf7[6],  sf9[7],  cf9[7]);
	FA FA9_8 (cf6[11], sf7[8],  cf7[7],  sf9[8],  cf9[8]);
	FA FA9_9 (cf6[12], sf7[9],  cf7[8],  sf9[9],  cf9[9]);
	FA FA9_10(ch6[2],  sf7[10], cf7[9],  sf9[10], cf9[10]);
	FA FA9_11(ch6[3],  sf7[11], cf7[10], sf9[11], cf9[11]);
	FA FA9_12(ch6[4], sf7[12], cf7[11], sf9[12], cf9[12]);

	HA HA9_3(sf7[13], cf7[12], sh9[3], ch9[3]);
	HA HA9_4(sf7[14], cf7[13], sh9[4], ch9[4]);
	HA HA9_5(sf4[13], cf7[14], sh9[5], ch9[5]);
	
	//stage4
	
	HA HAX_0(sh8[1], ch8[0], shx[0], chx[0]);
	HA HAX_1(sf8[0], ch8[1], shx[1], chx[1]);
	HA HAX_2(sf8[1], cf8[0], shx[2], chx[2]);
	
	FA FAX_0 (sf8[2], cf8[1], ch6[0], sfx[0], cfx[0]);
	FA FAX_1 (sf8[3], cf8[2], ch6[1], sfx[1], cfx[1]);
	FA FAX_2 (sf8[4], cf8[3], sh9[0], sfx[2], cfx[2]);
	FA FAX_3 (sf8[5], cf8[4], sh9[1], sfx[3], cfx[3]);
	FA FAX_4 (sf8[6], cf8[5], sh9[2], sfx[4], cfx[4]);
	FA FAX_5 (sf8[7], cf8[6], sf9[0], sfx[5], cfx[5]);
	FA FAX_6 (sf8[8], cf8[7], sf9[1], sfx[6], cfx[6]);
	FA FAX_7 (sf8[9], cf8[8], sf9[2], sfx[7], cfx[7]);
	FA FAX_8 (sf8[10], cf8[9], sf9[3], sfx[8], cfx[8]);
	FA FAX_9 (sf8[11], cf8[10], sf9[4], sfx[9], cfx[9]);
	FA FAX_10(sf8[12], cf8[11], sf9[5], sfx[10], cfx[10]);
	FA FAX_11(sf8[13], cf8[12], sf9[6], sfx[11], cfx[11]);

	FA FAX_12(sh8[2], cf8[13], sf9[7], sfx[12], cfx[12]);
	FA FAX_13(sh8[3], ch8[2], sf9[8], sfx[13], cfx[13]);
	FA FAX_14(sh6[2], ch8[3], sf9[9], sfx[14], cfx[14]);

	HA HAX_3(sh6[3], sf9[10], shx[3], chx[3]);
	HA HAX_4(sh6[4], sf9[11], shx[4], chx[4]);
	
	//
	HA HAY_0(cf9[1], ch4[0], shy[0], chy[0]);
	FA FAY_0(cf9[2], cf4[0], p[15][0], sfy[0], cfy[0]);
	FA FAY_1(cf9[3], cf4[1], p[15][1], sfy[1], cfy[1]);
	FA FAY_2(cf9[4], cf4[2], p[15][2], sfy[2], cfy[2]);
	FA FAY_3(cf9[5], cf4[3], p[15][3], sfy[3], cfy[3]);
	FA FAY_4(cf9[6], cf4[4], p[15][4], sfy[4], cfy[4]);
	FA FAY_5(cf9[7], cf4[5], p[15][5], sfy[5], cfy[5]);
	FA FAY_6(cf9[8], cf4[6], p[15][6], sfy[6], cfy[6]);
	FA FAY_7(cf9[9], cf4[7], p[15][7], sfy[7], cfy[7]);
	FA FAY_8 (cf9[10], cf4[8],  p[15][8],  sfy[8],  cfy[8]);
	FA FAY_9 (cf9[11], cf4[9],  p[15][9],  sfy[9],  cfy[9]);
	FA FAY_10(cf9[12], cf4[10], p[15][10], sfy[10], cfy[10]);
	
	FA FAY_11(ch9[3], cf4[11], p[15][11], sfy[11], cfy[11]);
	FA FAY_12(ch9[4],  cf4[12], p[15][12], sfy[12], cfy[12]);
	FA FAY_13(ch9[5],  cf4[13], p[15][13], sfy[13], cfy[13]);
	FA FAY_14(p[14][15], ch4[1], p[15][14], sfy[14], cfy[14]);
	
	//stage 5
	
	HA HAZ_0(shx[1], chx[0], shz[0], chz[0]);
	HA HAZ_1(shx[2], chx[1], shz[1], chz[1]);
	HA HAZ_2(sfx[0], chx[2], shz[2], chz[2]);
	HA HAZ_3(sfx[1], cfx[0], shz[3], chz[3]);
	HA HAZ_4(sfx[2], cfx[1], shz[4], chz[4]);

	FA FAZ_0(sfx[3], cfx[2], ch9[0], sfz[0], cfz[0]);
	FA FAZ_1(sfx[4], cfx[3], ch9[1], sfz[1], cfz[1]);
	FA FAZ_2(sfx[5], cfx[4], ch9[2], sfz[2], cfz[2]);
	FA FAZ_3(sfx[6], cfx[5], cf9[0], sfz[3], cfz[3]);
	FA FAZ_4(sfx[7], cfx[6], shy[0], sfz[4], cfz[4]);
	FA FAZ_5(sfx[8], cfx[7], sfy[0], sfz[5], cfz[5]);
	FA FAZ_6(sfx[9], cfx[8], sfy[1], sfz[6], cfz[6]);
	FA FAZ_7(sfx[10], cfx[9], sfy[2], sfz[7], cfz[7]);
	FA FAZ_8(sfx[11], cfx[10], sfy[3], sfz[8], cfz[8]);
	FA FAZ_9(sfx[12], cfx[11], sfy[4], sfz[9], cfz[9]);
	FA FAZ_10(sfx[13], cfx[12], sfy[5], sfz[10], cfz[10]);
	FA FAZ_11(sfx[14], cfx[13], sfy[6], sfz[11], cfz[11]);
	FA FAZ_12(shx[3], cfx[14], sfy[7], sfz[12], cfz[12]);
	FA FAZ_13(shx[4], chx[3], sfy[8], sfz[13], cfz[13]);
	FA FAZ_14(sf9[12], chx[4], sfy[9], sfz[14], cfz[14]);

	HA HAZ_5(sh9[3], sfy[10], shz[5], chz[5]);
	HA HAZ_6(sh9[4], sfy[11], shz[6], chz[6]);
	HA HAZ_7(sh9[5], sfy[12], shz[7], chz[7]);
	HA HAZ_8(sh4[1], sfy[13], shz[8], chz[8]);
	
	//stage 6

	HA HAW_0(shz[1], chz[0], shw[0], chw[0]);
	HA HAW_1(shz[2], chz[1], shw[1], chw[1]);
	HA HAW_2(shz[3], chz[2], shw[2], chw[2]);
	HA HAW_3(shz[4], chz[3], shw[3], chw[3]);
	HA HAW_4(sfz[0], chz[4], shw[4], chw[4]);
	HA HAW_5(sfz[1], cfz[0], shw[5], chw[5]);
	HA HAW_6(sfz[2], cfz[1], shw[6], chw[6]);
	HA HAW_7(sfz[3], cfz[2], shw[7], chw[7]);
	HA HAW_8(sfz[4], cfz[3], shw[8], chw[8]);
   
	FA FAW_0(sfz[5], cfz[4], chy[0], sfw[0], cfw[0]);
	FA FAW_1(sfz[6], cfz[5], cfy[0], sfw[1], cfw[1]);
	FA FAW_2(sfz[7], cfz[6], cfy[1], sfw[2], cfw[2]);
	FA FAW_3(sfz[8], cfz[7], cfy[2], sfw[3], cfw[3]);
	FA FAW_4(sfz[9], cfz[8], cfy[3], sfw[4], cfw[4]);
	FA FAW_5(sfz[10], cfz[9],  cfy[4],  sfw[5],  cfw[5]);
	FA FAW_6(sfz[11], cfz[10], cfy[5],  sfw[6],  cfw[6]);
	FA FAW_7(sfz[12], cfz[11], cfy[6],  sfw[7],  cfw[7]);
	FA FAW_8(sfz[13], cfz[12], cfy[7],  sfw[8],  cfw[8]);
	FA FAW_9(sfz[14], cfz[13], cfy[8],  sfw[9],  cfw[9]);
	FA FAW_10(shz[5], cfz[14], cfy[9],  sfw[10], cfw[10]);
	FA FAW_11(shz[6], chz[5],  cfy[10], sfw[11], cfw[11]);
	FA FAW_12(shz[7], chz[6],  cfy[11], sfw[12], cfw[12]);
	FA FAW_13(shz[8], chz[7],  cfy[12], sfw[13], cfw[13]);
	FA FAW_14(sfy[14], chz[8], cfy[13], sfw[14], cfw[14]);

	HA HAW_9(p[15][15], cfy[14], shw[9], chw[9]);
	
	//last stage RCA 
	
	/*HA HAU_0(shw[1], chw[0], shu[0], chu[0]);
		
	FA FAU_0(shw[2], chw[1], chu[0], sfu[0], cfu[0]);
	FA FAU_1(shw[3],  chw[2],  cfu[0],  sfu[1],  cfu[1]);
	FA FAU_2(shw[4],  chw[3],  cfu[1],  sfu[2],  cfu[2]);
	FA FAU_3(shw[5],  chw[4],  cfu[2],  sfu[3],  cfu[3]);
	FA FAU_4(shw[6],  chw[5],  cfu[3],  sfu[4],  cfu[4]);
	FA FAU_5(shw[7],  chw[6],  cfu[4],  sfu[5],  cfu[5]);
	FA FAU_6(shw[8],  chw[7],  cfu[5],  sfu[6],  cfu[6]);
	
	FA FAU_7(sfw[0],  chw[8],  cfu[6],  sfu[7],  cfu[7]);
	FA FAU_8(sfw[1],  cfw[0],  cfu[7],  sfu[8],  cfu[8]);
	FA FAU_9(sfw[2],  cfw[1],  cfu[8],  sfu[9],  cfu[9]);
	FA FAU_10(sfw[3], cfw[2],  cfu[9],  sfu[10], cfu[10]);
	FA FAU_11(sfw[4], cfw[3],  cfu[10], sfu[11], cfu[11]);
	FA FAU_12(sfw[5], cfw[4],  cfu[11], sfu[12], cfu[12]);
	FA FAU_13(sfw[6], cfw[5],  cfu[12], sfu[13], cfu[13]);
	FA FAU_14(sfw[7], cfw[6],  cfu[13], sfu[14], cfu[14]);
	FA FAU_15(sfw[8], cfw[7],  cfu[14], sfu[15], cfu[15]);
	FA FAU_16(sfw[9], cfw[8],  cfu[15], sfu[16], cfu[16]);
	FA FAU_17(sfw[10], cfw[9], cfu[16], sfu[17], cfu[17]);
	FA FAU_18(sfw[11], cfw[10], cfu[17], sfu[18], cfu[18]);
	FA FAU_19(sfw[12], cfw[11], cfu[18], sfu[19], cfu[19]);
	FA FAU_20(sfw[13], cfw[12], cfu[19], sfu[20], cfu[20]);
	FA FAU_21(sfw[14], cfw[13], cfu[20], sfu[21], cfu[21]);
	FA FAU_22(shw[9], cfw[14], cfu[21], sfu[22], cfu[22]);
	
	HA HAU_1(chw[9], cfu[22], shu[1],chu[1]);*/
	
	
	
	wire [31:0] SA0, SA1, SO;
	assign SA0={1'b0, shw[9], sfw[14:0], shw[8:0], shz[0], shx[0], sh8[0], sh5[0], sh0[0], p[0][0]};
	assign SA1={chw[9], cfw[14:0], chw[8:0], {7{1'b0}}};
	
	adderCLA32bit UU(.A(SA0), .B(SA1), .C(1'b0), .result(SO), .Cf());
	assign Result= SO;

	
	
	endmodule
	
	