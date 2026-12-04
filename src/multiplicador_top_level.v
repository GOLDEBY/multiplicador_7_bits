/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    MULTIPLICADOR 7 BITS		            //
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

module multiplicador_top_level						(
	input		[ 6:0] a_i									,
	input		[ 6:0] b_i									,
	output	[13:0] s_o									
);	
	
	//Declaracion de señales internas 	
	//Resultados de los multiplciadores	
	wire		[ 7:0] m1_w									;
	wire		[ 7:0] m2_w									;
	wire		[ 7:0] m3_w									;
	wire		[ 7:0] m4_w									;
	//Resultados de los desplazamientos 	
	wire		[11:0] sm2_w								;
	wire		[11:0] sm3_w								;
	wire		[15:0] sm4_w								;
	//Resultados de las suams
	wire		[13:0] sum0_w								;
	wire		[13:0] sum1_w								;
	//Acarreos de salida general (despreciar)
	wire 		[ 2:0] cout_w								;	
		
	//Asignacion de señales internas 	
	//Asignacion de los desplazamientos	
	assign sm2_w = {{m2_w << 3'b100}, 4'b0}		;	//Genera resutlado de 12 bits (concatena con 2)
	assign sm3_w = {{m3_w << 3'b100}, 4'b0}		;	//Genera resutlado de 12 bits (concatena con 2)
	assign sm4_w = {{m4_w << 4'b1000}, 8'b0}		;	//Genera resultado de 16 bits (desprecias 2 mas significativos)
	
	//Instancia de lso multiplicadores 
	multiplicador4			M1								(
		.a_i					(a_i				[3:0]		),
	   .b_i					(b_i				[3:0]		),
	   .s_o					(m1_w							)
	);	
		
	multiplicador4			M2								(
		.a_i					({1'b0, {a_i 	[6:4]	}}	),
	   .b_i					(b_i				[3:0]		),
	   .s_o					(m2_w							)
	);	
		
	multiplicador4			M3								(
		.a_i					(a_i				[3:0]		),
	   .b_i					({1'b0, {b_i 	[6:4]	}}	),
	   .s_o					(m3_w							)
	);	
		
	multiplicador4			M4								(	
		.a_i					({1'b0, {a_i 	[6:4]	}}	),
	   .b_i					({1'b0, {b_i 	[6:4]	}}	),
	   .s_o					(m4_w							)
	);
	
	//Instancia de los sumadores 
	kogge_stone_adder		ksa_M1_M2					(
		.a_i					({6'b0, {m1_w			}}	),
	   .b_i					({2'b0, {sm2_w			}}	),
	   .c_i					(1'b0							),
	   .s_o					(sum0_w						),
	   .c_o					(cout_w					[0])
	);
	
	kogge_stone_adder		ksa_M3_M4					(
		.a_i					({2'b0, {sm3_w			}}	),
	   .b_i					(sm4_w				[13:0]),
	   .c_i					(1'b0							),
	   .s_o					(sum1_w						),
	   .c_o					(cout_w					[1])
	);
	
	kogge_stone_adder		ksa_sum0_sum1				(
		.a_i					(sum0_w						),
	   .b_i					(sum1_w						),
	   .c_i					(1'b0							),
	   .s_o					(s_o							),
	   .c_o					(cout_w					[2])
	);
endmodule 
