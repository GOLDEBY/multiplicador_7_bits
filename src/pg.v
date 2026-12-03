/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    PG							            	//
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

module pg				(	
	input		a_i		,
	input		b_i		,
	output	p_o		, 
	output	g_o
);

	//Asignacion para el resultado p
	assign p_o = a_i ^ b_i;

	//Asignacion para el resultado g
	assign g_o = a_i & b_i; 
	
endmodule 