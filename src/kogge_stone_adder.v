/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    KOGGE STONE ADDER 14 BITS           //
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

module kogge_stone_adder					(
	input		[13:0] a_i						,
	input		[13:0] b_i						,
	input				 c_i						, 
	output	[13:0] s_o						,
	output			 c_o
);

	//Declaracion de señales internas 
	wire 		[13:0] cin_w					;	//Acarreos de entrada para los sumadores 
	wire		[13:0] cout_w					;	//Acarreo de salida para los sumadoires

	//Asignacion del acarreo de salida
	assign c_o = cin_w [13]					;

	//Instancia del generador de acarreos 
	carry_generator	carry_generatorv	(
		.a_i				(a_i					),
	   .b_i				(b_i					),
	   .c_i				(c_i					),
	   .cin_o			(cin_w				)
	);
	
	//Instancia de los FA
	full_adder			full_adder0			(
		.a_i				(a_i				[0]),
	   .b_i				(b_i				[0]),		
      .c_i				(c_i					),
      .s_o				(s_o  			[0]),
      .c_o				(cout_w			[0])
	);
	
	full_adder			full_adder1			(
		.a_i				(a_i				[1]),
	   .b_i				(b_i				[1]),		
      .c_i				(cin_w			[0]),
      .s_o				(s_o  			[1]),
      .c_o				(cout_w			[1])
	);
	
	
	full_adder			full_adder2			(
		.a_i				(a_i				[2]),
	   .b_i				(b_i				[2]),		
      .c_i				(cin_w			[1]),
      .s_o				(s_o  			[2]),
      .c_o				(cout_w			[2])
	);
	
	full_adder			full_adder3			(
		.a_i				(a_i				[3]),
	   .b_i				(b_i				[3]),		
      .c_i				(cin_w			[2]),
      .s_o				(s_o  			[3]),
      .c_o				(cout_w        [3])
	);
	
	full_adder			full_adder4			(
		.a_i				(a_i				[4]),
	   .b_i				(b_i				[4]),		
      .c_i				(cin_w			[3]),
      .s_o				(s_o  			[4]),
      .c_o				(cout_w        [4])
	);
	
	full_adder			full_adder5			(
		.a_i				(a_i				[5]),
	   .b_i				(b_i				[5]),		
      .c_i				(cin_w			[4]),
      .s_o				(s_o  			[5]),
      .c_o				(cout_w        [5])
	);
	
	full_adder			full_adder6			(
		.a_i				(a_i				[6]),
	   .b_i				(b_i				[6]),		
      .c_i				(cin_w			[5]),
      .s_o				(s_o  			[6]),
      .c_o				(cout_w        [6])
	);
	
	full_adder			full_adder7			(
		.a_i				(a_i				[7]),
	   .b_i				(b_i				[7]),		
      .c_i				(cin_w			[6]),
      .s_o				(s_o  			[7]),
      .c_o				(cout_w        [7])
	);
	
	full_adder			full_adder8			(
		.a_i				(a_i				[8]),
	   .b_i				(b_i				[8]),		
      .c_i				(cin_w			[7]),
      .s_o				(s_o  			[8]),
      .c_o				(cout_w        [8])
	);
	
	full_adder			full_adder9			(
		.a_i				(a_i				[9]),
	   .b_i				(b_i				[9]),		
      .c_i				(cin_w			[8]),
      .s_o				(s_o  			[9]),
      .c_o				(cout_w        [9])
	);
	
	full_adder			full_adder10		(
		.a_i				(a_i			  [10]),
	   .b_i				(b_i			  [10]),		
      .c_i				(cin_w		  [ 9]),
      .s_o				(s_o  		  [10]),
      .c_o				(cout_w       [10])
	);
	
	full_adder			full_adder11		(
		.a_i				(a_i			  [11]),
	   .b_i				(b_i			  [11]),		
      .c_i				(cin_w		  [10]),
      .s_o				(s_o  		  [11]),
      .c_o				(cout_w       [11])
	);
	
	full_adder			full_adder12		(
		.a_i				(a_i			  [12]),
	   .b_i				(b_i			  [12]),		
      .c_i				(cin_w		  [11]),
      .s_o				(s_o  		  [12]),
      .c_o				(cout_w       [12])
	);
	
	full_adder			full_adder13		(
		.a_i				(a_i		     [13]),
	   .b_i				(b_i		     [13]),		
      .c_i				(cin_w	     [12]),
      .s_o				(s_o  	     [13]),
      .c_o				(cout_w       [13])
	);
	
endmodule 