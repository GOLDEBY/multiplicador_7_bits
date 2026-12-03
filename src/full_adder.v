/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    FULL ADDER 					            //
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

module full_adder		(	
	input		a_i		,
	input		b_i		,
	input		c_i		,
	output	s_o		, 
	output	c_o
);

	//Asignacion para el resultado de la suma 
	assign s_o = a_i ^ b_i ^ c_i;

	//Asignacion para el acarreo de salida 
	assign c_o = (a_i & b_i) | (a_i & c_i) | (b_i & c_i); 
	
endmodule 