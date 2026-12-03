/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    CARRY GENERATOR			            //
 *	INSTITUTO:  INSTITUTO POLITECNICO NACIONAL      //
 *	AUTORES:    UPIIAP - RTL FORCE                  //
 *             UPIIAP - ARES LAB 			         //
 *             LAGARTO - UPIIAP DIVISION           //
 * SUPERVISO:  JORGE EDUARDO GARCIA RUIZ           //
 *					DANIEL TAPIA VALENCIA 					//
 *             ROBERTO ROMERO ESPINOSA					//
 *	TEAM LIDER: JOSE FLORES                         //
 *                                                 //
 ******************
*/

module carry_generator(
	input		[13:0] a_i					,
	input		[13:0] b_i					,
	input				 c_i					,
	output 	[13:0] cin_o
);

	//Seccion de declaracion de señales internas 
	wire 		[13:0] p_w					;
	wire 		[13:0] g_w					;
	wire 		[12:0] px1_w				;
	wire 		[12:0] gx1_w				;
	wire 		[11:0] px2_w				;
	wire 		[11:0] gx2_w				;
	wire		[ 9:0] px4_w				;
	wire		[ 9:0] gx4_w				;
	wire		[ 5:0] px8_w				;
	wire		[ 5:0] gx8_w				;
	
	//Instancias para el primer calculo de pg
	pg					pg0					(	
		.a_i			(a_i				[0]),
	   .b_i			(b_i				[0]),
	   .p_o			(p_w				[0]),
	   .g_o			(g_w				[0])
	);
	
	pg					pg1					(	
		.a_i			(a_i				[1]),
	   .b_i			(b_i				[1]),
	   .p_o			(p_w				[1]),
	   .g_o			(g_w				[1])
	);
	
	pg					pg2					(	
		.a_i			(a_i				[2]),
	   .b_i			(b_i				[2]),
	   .p_o			(p_w				[2]),
	   .g_o			(g_w				[2])
	);
	
	pg					pg3					(	
		.a_i			(a_i				[3]),
	   .b_i			(b_i				[3]),
	   .p_o			(p_w				[3]),
	   .g_o			(g_w				[3])
	);
	
	pg					pg4					(	
		.a_i			(a_i				[4]),
	   .b_i			(b_i				[4]),
	   .p_o			(p_w				[4]),
	   .g_o			(g_w				[4])
	);
	
	pg					pg5					(	
		.a_i			(a_i				[5]),
	   .b_i			(b_i				[5]),
	   .p_o			(p_w				[5]),
	   .g_o			(g_w				[5])
	);
	
	pg					pg6					(	
		.a_i			(a_i				[6]),
	   .b_i			(b_i				[6]),
	   .p_o			(p_w				[6]),
	   .g_o			(g_w				[6])
	);
	
	pg					pg7					(	
		.a_i			(a_i				[7]),
	   .b_i			(b_i				[7]),
	   .p_o			(p_w				[7]),
	   .g_o			(g_w				[7])
	);
	
	pg					pg8					(	
		.a_i			(a_i				[8]),
	   .b_i			(b_i				[8]),
	   .p_o			(p_w				[8]),
	   .g_o			(g_w				[8])
	);
	
	pg					pg9					(	
		.a_i			(a_i				[9]),
	   .b_i			(b_i				[9]),
	   .p_o			(p_w				[9]),
	   .g_o			(g_w				[9])
	);
	
	pg					pg10					(	
		.a_i			(a_i			  [10]),
	   .b_i			(b_i			  [10]),
	   .p_o			(p_w			  [10]),
	   .g_o			(g_w			  [10])
	);
	
	pg					pg11					(	
		.a_i			(a_i			  [11]),
	   .b_i			(b_i			  [11]),
	   .p_o			(p_w			  [11]),
	   .g_o			(g_w			  [11])
	);
	
	pg					pg12					(	
		.a_i			(a_i			  [12]),
	   .b_i			(b_i			  [12]),
	   .p_o			(p_w			  [12]),
	   .g_o			(g_w			  [12])
	);
	
	pg					pg13					(	
		.a_i			(a_i			  [13]),
	   .b_i			(b_i			  [13]),
	   .p_o			(p_w			  [13]),
	   .g_o			(g_w			  [13])
	);
	
	//Instancias para el primer calculo de pgx
	pgx				pgx1_10				(
		.pprev_i		(p_w				[0]),
	   .gprev_i		(g_w				[0]),
	   .p_i			(p_w				[1]),
	   .g_i			(g_w				[1]),
	   .p_o			(px1_w			[0]),
	   .g_o			(gx1_w			[0])
	);
	
	pgx				pgx1_21				(
		.pprev_i		(p_w				[1]),
	   .gprev_i		(g_w				[1]),
	   .p_i			(p_w				[2]),
	   .g_i			(g_w				[2]),
	   .p_o			(px1_w			[1]),
	   .g_o			(gx1_w			[1])
	);
	
	pgx				pgx1_32				(
		.pprev_i		(p_w				[2]),
	   .gprev_i		(g_w				[2]),
	   .p_i			(p_w				[3]),
	   .g_i			(g_w				[3]),
	   .p_o			(px1_w			[2]),
	   .g_o			(gx1_w			[2])
	);
	
	pgx				pgx1_43				(
		.pprev_i		(p_w				[3]),
	   .gprev_i		(g_w				[3]),
	   .p_i			(p_w				[4]),
	   .g_i			(g_w				[4]),
	   .p_o			(px1_w			[3]),
	   .g_o			(gx1_w			[3])
	);
	
	pgx				pgx1_54				(
		.pprev_i		(p_w				[4]),
	   .gprev_i		(g_w				[4]),
	   .p_i			(p_w				[5]),
	   .g_i			(g_w				[5]),
	   .p_o			(px1_w			[4]),
	   .g_o			(gx1_w			[4])
	);
	
	pgx				pgx1_65				(
		.pprev_i		(p_w				[5]),
	   .gprev_i		(g_w				[5]),
	   .p_i			(p_w				[6]),
	   .g_i			(g_w				[6]),
	   .p_o			(px1_w			[5]),
	   .g_o			(gx1_w			[5])
	);
	
	pgx				pgx1_76				(
		.pprev_i		(p_w				[6]),
	   .gprev_i		(g_w				[6]),
	   .p_i			(p_w				[7]),
	   .g_i			(g_w				[7]),
	   .p_o			(px1_w			[6]),
	   .g_o			(gx1_w			[6])
	);
	
	pgx				pgx1_87				(
		.pprev_i		(p_w				[7]),
	   .gprev_i		(g_w				[7]),
	   .p_i			(p_w				[8]),
	   .g_i			(g_w				[8]),
	   .p_o			(px1_w			[7]),
	   .g_o			(gx1_w			[7])
	);
	
	pgx				pgx1_98				(
		.pprev_i		(p_w				[8]),
	   .gprev_i		(g_w				[8]),
	   .p_i			(p_w				[9]),
	   .g_i			(g_w				[9]),
	   .p_o			(px1_w			[8]),
	   .g_o			(gx1_w			[8])
	);
	
	pgx				pgx1_109				(
		.pprev_i		(p_w				[9]),
	   .gprev_i		(g_w			 	[9]),
	   .p_i			(p_w			  [10]),
	   .g_i			(g_w			  [10]),
	   .p_o			(px1_w			[9]),
	   .g_o			(gx1_w			[9])
	);
	
	pgx				pgx1_1110			(
		.pprev_i		(p_w			  [10]),
	   .gprev_i		(g_w			  [10]),
	   .p_i			(p_w			  [11]),
	   .g_i			(g_w			  [11]),
	   .p_o			(px1_w		  [10]),
	   .g_o			(gx1_w		  [10])
	);
	
	pgx				pgx1_1211			(
		.pprev_i		(p_w				[11]),
	   .gprev_i		(g_w				[11]),
	   .p_i			(p_w				[12]),
	   .g_i			(g_w				[12]),
	   .p_o			(px1_w			[11]),
	   .g_o			(gx1_w			[11])
	);
	
	pgx				pgx1_1312			(
		.pprev_i		(p_w			  [12]),
	   .gprev_i		(g_w			  [12]),
	   .p_i			(p_w			  [13]),
	   .g_i			(g_w			  [13]),
	   .p_o			(px1_w		  [12]),
	   .g_o			(gx1_w		  [12])
	);
	
	//Instancias para el segundo calculo de pgx
	pgx				pgx2_20				(
		.pprev_i		(p_w				[0]),
	   .gprev_i		(g_w				[0]),
	   .p_i			(px1_w			[1]),
	   .g_i			(gx1_w			[1]),
	   .p_o			(px2_w			[0]),
	   .g_o			(gx2_w			[0])
	);
	
	pgx				pgx2_30				(
		.pprev_i		(px1_w			[0]),
	   .gprev_i		(gx1_w			[0]),
	   .p_i			(px1_w			[2]),
	   .g_i			(gx1_w			[2]),
	   .p_o			(px2_w			[1]),
	   .g_o			(gx2_w			[1])
	);
	
	pgx				pgx2_41				(
		.pprev_i		(px1_w			[1]),
	   .gprev_i		(gx1_w			[1]),
	   .p_i			(px1_w			[3]),
	   .g_i			(gx1_w			[3]),
	   .p_o			(px2_w			[2]),
	   .g_o			(gx2_w			[2])
	);
	
	pgx				pgx2_52				(
		.pprev_i		(px1_w			[2]),
	   .gprev_i		(gx1_w			[2]),
	   .p_i			(px1_w			[4]),
	   .g_i			(gx1_w			[4]),
	   .p_o			(px2_w			[3]),
	   .g_o			(gx2_w			[3])
	);
	
	pgx				pgx2_63				(
		.pprev_i		(px1_w			[3]),
	   .gprev_i		(gx1_w			[3]),
	   .p_i			(px1_w			[5]),
	   .g_i			(gx1_w			[5]),
	   .p_o			(px2_w			[4]),
	   .g_o			(gx2_w			[4])
	);
	
	pgx				pgx2_74				(
		.pprev_i		(px1_w			[4]),
	   .gprev_i		(gx1_w			[4]),
	   .p_i			(px1_w			[6]),
	   .g_i			(gx1_w			[6]),
	   .p_o			(px2_w			[5]),
	   .g_o			(gx2_w			[5])
	);
	
	pgx				pgx2_85				(
		.pprev_i		(px1_w			[5]),
	   .gprev_i		(gx1_w			[5]),
	   .p_i			(px1_w			[7]),
	   .g_i			(gx1_w			[7]),
	   .p_o			(px2_w			[6]),
	   .g_o			(gx2_w			[6])
	);
	
	pgx				pgx2_96				(
		.pprev_i		(px1_w			[6]),
	   .gprev_i		(gx1_w			[6]),
	   .p_i			(px1_w			[8]),
	   .g_i			(gx1_w			[8]),
	   .p_o			(px2_w			[7]),
	   .g_o			(gx2_w			[7])
	);
	
	pgx				pgx2_107				(
		.pprev_i		(px1_w			[7]),
	   .gprev_i		(gx1_w			[7]),
	   .p_i			(px1_w			[9]),
	   .g_i			(gx1_w			[9]),
	   .p_o			(px2_w			[8]),
	   .g_o			(gx2_w			[8])
	);
	
	pgx				pgx2_118				(
		.pprev_i		(px1_w			[8]),
	   .gprev_i		(gx1_w			[8]),
	   .p_i			(px1_w		  [10]),
	   .g_i			(gx1_w		  [10]),
	   .p_o			(px2_w			[9]),
	   .g_o			(gx2_w			[9])
	);
	
	pgx				pgx2_129				(
		.pprev_i		(px1_w			[9]),
	   .gprev_i		(gx1_w			[9]),
	   .p_i			(px1_w		  [11]),
	   .g_i			(gx1_w		  [11]),
	   .p_o			(px2_w		  [10]),
	   .g_o			(gx2_w		  [10])
	);
	
	pgx				pgx2_1310			(
		.pprev_i		(px1_w		  [10]),
	   .gprev_i		(gx1_w		  [10]),
	   .p_i			(px1_w		  [12]),
	   .g_i			(gx1_w		  [12]),
	   .p_o			(px2_w		  [11]),
	   .g_o			(gx2_w		  [11])
	);
	
	//Instancias para el tercer calculo de pgx
	pgx				pgx4_40				(
		.pprev_i		(p_w				[0]),
	   .gprev_i		(g_w				[0]),
	   .p_i			(px2_w			[2]),
	   .g_i			(gx2_w			[2]),
	   .p_o			(px4_w			[0]),
	   .g_o			(gx4_w			[0])
	);
	
	pgx				pgx4_50				(
		.pprev_i		(px1_w			[0]),
	   .gprev_i		(gx1_w			[0]),
	   .p_i			(px2_w			[3]),
	   .g_i			(gx2_w			[3]),
	   .p_o			(px4_w			[1]),
	   .g_o			(gx4_w			[1])
	);
	
	pgx				pgx4_60				(
		.pprev_i		(px2_w			[0]),
	   .gprev_i		(gx2_w			[0]),
	   .p_i			(px2_w			[4]),
	   .g_i			(gx2_w			[4]),
	   .p_o			(px4_w			[2]),
	   .g_o			(gx4_w			[2])
	);
	
	pgx				pgx4_70				(
		.pprev_i		(px2_w			[1]),
	   .gprev_i		(gx2_w			[1]),
	   .p_i			(px2_w			[5]),
	   .g_i			(gx2_w			[5]),
	   .p_o			(px4_w			[3]),
	   .g_o			(gx4_w			[3])
	);
	
	pgx				pgx4_81				(
		.pprev_i		(px2_w			[2]),
	   .gprev_i		(gx2_w			[2]),
	   .p_i			(px2_w			[6]),
	   .g_i			(gx2_w			[6]),
	   .p_o			(px4_w			[4]),
	   .g_o			(gx4_w			[4])
	);
	
	pgx				pgx4_92				(
		.pprev_i		(px2_w			[3]),
	   .gprev_i		(gx2_w			[3]),
	   .p_i			(px2_w			[7]),
	   .g_i			(gx2_w			[7]),
	   .p_o			(px4_w			[5]),
	   .g_o			(gx4_w			[5])
	);
	
	pgx				pgx4_103				(
		.pprev_i		(px2_w			[4]),
	   .gprev_i		(gx2_w			[4]),
	   .p_i			(px2_w			[8]),
	   .g_i			(gx2_w			[8]),
	   .p_o			(px4_w			[6]),
	   .g_o			(gx4_w			[6])
	);
	
	pgx				pgx4_114				(
		.pprev_i		(px2_w			[5]),
	   .gprev_i		(gx2_w			[5]),
	   .p_i			(px2_w			[9]),
	   .g_i			(gx2_w			[9]),
	   .p_o			(px4_w			[7]),
	   .g_o			(gx4_w			[7])
	);
	
	pgx				pgx4_125				(
		.pprev_i		(px2_w			[6]),
	   .gprev_i		(gx2_w			[6]),
	   .p_i			(px2_w		  [10]),
	   .g_i			(gx2_w		  [10]),
	   .p_o			(px4_w			[8]),
	   .g_o			(gx4_w			[8])
	);
	
	pgx				pgx4_136				(
		.pprev_i		(px2_w			[7]),
	   .gprev_i		(gx2_w			[7]),
	   .p_i			(px2_w		  [11]),
	   .g_i			(gx2_w		  [11]),
	   .p_o			(px4_w			[9]),
	   .g_o			(gx4_w			[9])
	);
	
	//Instancias para el cuarto calculo de pgx
	pgx				pgx8_80				(
		.pprev_i		(p_w				[0]),
	   .gprev_i		(g_w				[0]),
	   .p_i			(px4_w			[4]),
	   .g_i			(gx4_w			[4]),
	   .p_o			(px8_w			[0]),
	   .g_o			(gx8_w			[0])
	);
	
	pgx				pgx8_90				(
		.pprev_i		(px1_w			[0]),
	   .gprev_i		(gx1_w			[0]),
	   .p_i			(px4_w			[5]),
	   .g_i			(gx4_w			[5]),
	   .p_o			(px8_w			[1]),
	   .g_o			(gx8_w			[1])
	);
	
	pgx				pgx8_100				(
		.pprev_i		(px2_w			[0]),
	   .gprev_i		(gx2_w			[0]),
	   .p_i			(px4_w			[6]),
	   .g_i			(gx4_w			[6]),
	   .p_o			(px8_w			[2]),
	   .g_o			(gx8_w			[2])
	);
	
	pgx				pgx8_110				(
		.pprev_i		(px2_w			[1]),
	   .gprev_i		(gx2_w			[1]),
	   .p_i			(px4_w			[7]),
	   .g_i			(gx4_w			[7]),
	   .p_o			(px8_w			[3]),
	   .g_o			(gx8_w			[3])
	);
	
	pgx				pgx8_120				(
		.pprev_i		(px4_w			[0]),
	   .gprev_i		(gx4_w			[0]),
	   .p_i			(px4_w			[8]),
	   .g_i			(gx4_w			[8]),
	   .p_o			(px8_w			[4]),
	   .g_o			(gx8_w			[4])
	);
	
	pgx				pgx8_130				(
		.pprev_i		(px4_w			[1]),
	   .gprev_i		(gx4_w			[1]),
	   .p_i			(px4_w			[9]),
	   .g_i			(gx4_w			[9]),
	   .p_o			(px8_w			[5]),
	   .g_o			(gx8_w			[5])
	);
	
	//Instancias para el calculo de los acarreos 
	carry_calc		carry_calc1			(
		.p_i			(p_w				[0]),	
	   .g_i			(g_w				[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[0])
	);
	
	carry_calc		carry_calc2			(
		.p_i			(px1_w			[0]),	
	   .g_i			(gx1_w			[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[1])
	);
	
	carry_calc		carry_calc3			(
		.p_i			(px2_w			[0]),	
	   .g_i			(gx2_w			[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[2])
	);
	
	carry_calc		carry_calc4			(
		.p_i			(px2_w			[1]),	
	   .g_i			(gx2_w			[1]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[3])
	);
	
	carry_calc		carry_calc5			(
		.p_i			(px4_w			[0]),	
	   .g_i			(gx4_w			[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[4])
	);
	
	carry_calc		carry_calc6			(
		.p_i			(px4_w			[1]),	
	   .g_i			(gx4_w			[1]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[5])
	);
	
	carry_calc		carry_calc7			(
		.p_i			(px4_w			[2]),	
	   .g_i			(gx4_w			[2]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[6])
	);
	
	carry_calc		carry_calc8			(
		.p_i			(px4_w			[3]),	
	   .g_i			(gx4_w			[3]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[7])
	);
	
	carry_calc		carry_calc9			(
		.p_i			(px8_w			[0]),	
	   .g_i			(gx8_w			[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[8])
	);
	
	carry_calc		carry_calc10		(
		.p_i			(px8_w			[1]),	
	   .g_i			(gx8_w			[1]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[9])
	);
	
	carry_calc		carry_calc11		(
		.p_i			(px8_w			[2]),	
	   .g_i			(gx8_w			[2]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o		  [10])
	);
	
	carry_calc		carry_calc12		(
		.p_i			(px8_w			[3]),	
	   .g_i			(gx8_w			[3]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o		  [11])
	);
	
	carry_calc		carry_calc13		(
		.p_i			(px8_w			[4]),	
	   .g_i			(gx8_w			[4]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o		  [12])
	);
	
	carry_calc		carry_calc14		(
		.p_i			(px8_w			[5]),	
	   .g_i			(gx8_w			[5]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o		  [13])
	);
	
endmodule 