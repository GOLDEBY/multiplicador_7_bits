/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    MULTIPLICADOR 4 BITS		            //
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

module multiplicador4							(
	input 	[3:0] a_i							,
	input 	[3:0] b_i							,
	output	[7:0] s_o		
);

	//Declaracion de señales internas 
	//Señales para almacenar las and
	wire 		[3:0]	and0_w						;
	wire 		[3:0]	and1_w						;
	wire 		[3:0]	and2_w						;
	wire 		[3:0]	and3_w						;
	//Señales para almacenar las sumas 
	wire 		[3:0]	sum0_w						;
	wire 		[3:0]	sum1_w						;
	wire 		[3:0]	sum2_w						;
	wire 		[3:0]	sum3_w						;
	//Señales para almacenar los acarreos 
	wire 		[3:0]	cout0_w						;
	wire 		[3:0]	cout1_w						;
	wire 		[3:0]	cout2_w						;
	wire 		[3:0]	cout3_w						;
	
	//Asignacion de las and
	//Fila 1 
	assign and0_w [0] = a_i [0] & b_i [0]	;
	assign and0_w [1] = a_i [1] & b_i [0]	;
	assign and0_w [2] = a_i [2] & b_i [0]	;
	assign and0_w [3] = a_i [3] & b_i [0]	;
		
	//Fila 2 	
	assign and1_w [0] = a_i [0] & b_i [1]	;
	assign and1_w [1] = a_i [1] & b_i [1]	;
	assign and1_w [2] = a_i [2] & b_i [1]	;
	assign and1_w [3] = a_i [3] & b_i [1]	;
		
	//Fila 3	
	assign and2_w [0] = a_i [0] & b_i [2]	;
	assign and2_w [1] = a_i [1] & b_i [2]	;
	assign and2_w [2] = a_i [2] & b_i [2]	;
	assign and2_w [3] = a_i [3] & b_i [2]	;
		
	//Fila 4	
	assign and3_w [0] = a_i [0] & b_i [3]	;
	assign and3_w [1] = a_i [1] & b_i [3]	;
	assign and3_w [2] = a_i [2] & b_i [3]	;
	assign and3_w [3] = a_i [3] & b_i [3]	;
	
	//Asignacion de salidas 
	assign s_o [0] = and0_w [0]				;
	assign s_o [1] = sum0_w [0]				;
	assign s_o [2] = sum1_w [0]				;
	assign s_o [3] = sum2_w [0]				;
	assign s_o [4] = sum3_w [0]				;
	assign s_o [5] = sum3_w [1]				;
	assign s_o [6] = sum3_w [2]				;
	assign s_o [7] = sum3_w [3]				;
	
	//Instancia de los sumadores para el multiplicador 
	//Fila 1
	half_adder		half_adder00				(
		.a_i			(and0_w 					[1]),
	   .b_i			(and1_w 					[0]),
	   .s_o			(sum0_w					[0]),
		.c_o			(cout0_w					[0])
	);
	
	half_adder		half_adder01				(
		.a_i			(and0_w 					[2]),
	   .b_i			(and1_w 					[1]),
	   .s_o			(sum0_w					[1]),
		.c_o			(cout0_w					[1])
	);
	
	half_adder		half_adder02				(
		.a_i			(and0_w 					[3]),
	   .b_i			(and1_w 					[2]),
	   .s_o			(sum0_w					[2]),
		.c_o			(cout0_w					[2])
	);
	
	half_adder		half_adder03				(
		.a_i			(1'b0							),
	   .b_i			(and1_w 					[3]),
	   .s_o			(sum0_w					[3]),
		.c_o			(cout0_w					[3])
	);
	
	//Fila 2
	full_adderm		full_adder10				(
		.a_i			(and2_w 					[0]),			
	   .b_i			(sum0_w					[1]),			
	   .c_i			(cout0_w					[0]),			
	   .s_o			(sum1_w					[0]),	
	   .c_o			(cout1_w					[0])	
	);
	
	full_adderm		full_adder11				(
		.a_i			(and2_w 					[1]),			
	   .b_i			(sum0_w					[2]),			
	   .c_i			(cout0_w					[1]),			
	   .s_o			(sum1_w					[1]),	
	   .c_o			(cout1_w					[1])	
	);
	
	full_adderm		full_adder12				(
		.a_i			(and2_w 					[2]),			
	   .b_i			(sum0_w					[3]),			
	   .c_i			(cout0_w					[2]),			
	   .s_o			(sum1_w					[2]),	
	   .c_o			(cout1_w					[2])	
	);
	
	half_adder		half_adder13				(
		.a_i			(and2_w 					[3]),
	   .b_i			(cout0_w					[3]),
	   .s_o			(sum1_w					[3]),
		.c_o			(cout1_w					[3])
	);
	
	//Fila 3
	full_adderm		full_adder20				(
		.a_i			(and3_w 					[0]),			
	   .b_i			(sum1_w					[1]),			
	   .c_i			(cout1_w					[0]),			
	   .s_o			(sum2_w					[0]),	
	   .c_o			(cout2_w					[0])	
	);
	
	full_adderm		full_adder21				(
		.a_i			(and3_w 					[1]),			
	   .b_i			(sum1_w					[2]),			
	   .c_i			(cout1_w					[1]),			
	   .s_o			(sum2_w					[1]),	
	   .c_o			(cout2_w					[1])	
	);
	
	full_adderm		full_adder22				(
		.a_i			(and3_w 					[2]),			
	   .b_i			(sum1_w					[3]),			
	   .c_i			(cout1_w					[2]),			
	   .s_o			(sum2_w					[2]),	
	   .c_o			(cout2_w					[2])	
	);
	
	half_adder		half_adder23				(
		.a_i			(and3_w 					[3]),
	   .b_i			(cout1_w					[3]),
	   .s_o			(sum2_w					[3]),
		.c_o			(cout2_w					[3])
	);
	
	//Fila 4
	half_adder		half_adder30				(
		.a_i			(sum2_w					[1]),
	   .b_i			(cout2_w					[0]),
	   .s_o			(sum3_w					[0]),
		.c_o			(cout3_w					[0])
	);
	
	full_adderm		full_adder31				(
		.a_i			(sum2_w					[2]),			
	   .b_i			(cout2_w					[1]),			
	   .c_i			(cout3_w					[0]),			
	   .s_o			(sum3_w					[1]),	
	   .c_o			(cout3_w					[1])	
	);
	
	full_adderm		full_adder32				(
		.a_i			(sum2_w					[3]),			
	   .b_i			(cout2_w					[2]),			
	   .c_i			(cout3_w					[1]),			
	   .s_o			(sum3_w					[2]),	
	   .c_o			(cout3_w					[2])	
	);
	
	half_adder		half_adder33				(
		.a_i			(cout2_w					[3]),
	   .b_i			(cout3_w					[2]),
	   .s_o			(sum3_w					[3]),
		.c_o			(cout3_w					[3])
	);
	
endmodule 
