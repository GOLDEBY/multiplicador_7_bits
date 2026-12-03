/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    PGx							            //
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

module pgx(
	input		pprev_i							,
	input		gprev_i							,
	input		p_i								,
	input		g_i								,
	output	p_o								,
	output	g_o		
);

	//Calculo de p
	assign p_o = p_i & pprev_i				;
	
	//Calculo de g
	assign g_o = (p_i & gprev_i) | g_i	;
	
endmodule 