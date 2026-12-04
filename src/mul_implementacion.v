/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    MULTIPLICADOR IMPLEMENTACION        //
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

module mul_implementacion(
	input		[ 6:0] a_i					,
	input		[ 6:0] b_i					,
	input				 sel_i				,
	output	[ 6:0] s_o	
);

	//Declaracion de señales internas 
	wire 		[13:0] sal_w				;
	
	//Seleccion de salida (parte alta/parte baja)
	assign s_o = (sel_i) ? sal_w[13:7] : sal_w [6:0];
	
	//Instancia del top level 
	multiplicador_top_level 	mul7	(
		.a_i							(a_i	),
	   .b_i							(b_i	),
	   .s_o							(sal_w)
	);

endmodule 

/*
 ******************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ******************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    MULTIPLICADOR IMPLEMENTACION TB     //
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

module mul_implementacion_tb(							);

	//Entradas son reg 
	reg	[6:0] a_r										;
	reg	[6:0] b_r										;
	reg 			sel_r										;
	
	//Salidas son wire
	wire 	[6:0] s_w										;
	
	//Instancia del modulo 
	mul_implementacion			DUT					(		
		.a_i							(a_r					),
		.b_i							(b_r					),
		.sel_i						(sel_r				),
		.s_o							(s_w					)
	);
	
	//Bloque inicial 
	initial 
	begin
		a_r = 	7'b0										;
		b_r = 	7'b0										;
		sel_r = 	1'b0										;
	end
	
	//Aplciacion de estimulos
	always 
	begin
		// Resultado 14'h0E1
		#100
			a_r = 7'h0F										;
			b_r = 7'h0F										;
			sel_r = 1'b0									;
		// Resultado 14'h100							
		#100							
			a_r = 7'h10										;
			b_r = 7'h10										;
			sel_r = 1'b0									;
		// Resultado 14'h0F0
		#100
			a_r = 7'h0F										;
			b_r = 7'h10										;
			sel_r = 1'b0									;
		// Resultado 14'h3F01						
		#100						
			a_r = 7'h7F										;
			b_r = 7'h7F										;
			sel_r = 1'b0									;
		// Resultado 14'h0DF2						
		#100						
			a_r = 7'h55										;
			b_r = 7'h2A										;
			sel_r = 1'b0									;
		// Resultado 14'h3D86						
		#100						
			a_r = 7'h7E										;
			b_r = 7'h7D										;
			sel_r = 1'b1									;
		// Resultado 14'h0FAF						
		#100							
			a_r = 7'h49										;
			b_r = 7'h37										;
			sel_r = 1'b1									;
		// Resultado 14'h0FFF						
		#100						
			a_r = 7'h3F										;
			b_r = 7'h41										;
			sel_r = 1'b1									;
		// Resultado 14'h0DDD						
		#100						
			a_r = 7'h5B										;
			b_r = 7'h27										;
			sel_r = 1'b1									;
		// Resultado 14'h2357						
		#100						
			a_r = 7'h6D										;
			b_r = 7'h53										;
			sel_r = 1'b1									;
	end
endmodule 
