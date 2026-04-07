if (!visivel) exit;

draw_self();

if(tipo_interacao == TIPO_INTERACAO.ITEM) {
	if(palavra.texto != "" && palavra.visivel){
		var y_txt = y + -50;
		var txt_x = x - string_width(palavra.texto) / 2;
		
		if(palavra.bloqueada){
			draw_set_alpha(0.8);
			draw_set_color(c_white);
		}
		
		draw_text(txt_x, y_txt, palavra.texto);
		draw_set_alpha(1);
	    draw_set_color(c_white);
		
		if (global.alvo == id)
		{
		    var len = string_length(global.digitado);

		    draw_text_color(
		        txt_x, y_txt,
		        string_copy(palavra.texto, 1, len),
		        c_lime, c_lime, c_lime, c_lime, 1
		    );

		    draw_text(
		        txt_x + string_width(string_copy(palavra.texto, 1, len)),
		        y_txt,
		        string_copy(palavra.texto, len + 1, string_length(palavra.texto))
		    );

		    exit;
		}

		// PALAVRAS CANDIDATAS
		if (ds_list_find_index(global.palavras_validas, id) != -1)
		{
		    var len = string_length(global.digitado);

		    draw_text_color(
		        txt_x, y_txt,
		        string_copy(palavra.texto, 1, len),
		        make_color_rgb(0, 200, 0),
		        make_color_rgb(0, 200, 0),
		        make_color_rgb(0, 200, 0),
		        make_color_rgb(0, 200, 0),
		        1
		    );

		    draw_text(
		        txt_x + string_width(string_copy(palavra.texto, 1, len)),
		        y_txt,
		        string_copy(palavra.texto, len + 1, string_length(palavra.texto))
		    );

		    exit;
		}


		// NORMAL
		draw_text(txt_x, y_txt, palavra.texto);

	    exit;
	}
	
}

//VER AREA APROX
//draw_set_color(c_purple);
//draw_set_alpha(0.4);
//draw_circle(item_x, item_y, area_aprox, false);
//draw_set_alpha(1);



//BALAO NPC (PAGANDO)

//// Só desenha se o balão estiver visível
//if (!item_data.balao_pedido.visivel) return;

//// 🔹 Tamanho fixo do balão
//var largura_balao = 150;
//var altura_balao  = 92;

//// Margem vertical acima do NPC
//var deslocamento_y = offset_y != undefined ? offset_y : -50;

//// Posição centralizada acima do NPC
//var bx = x - largura_balao / 2;
//var by = y + deslocamento_y - altura_balao - 10;

//// 🔹 Desenha o balão
//draw_sprite_stretched(spr_balao_pedido, 0, bx, by, largura_balao, altura_balao);

//// 🔹 DESENHA APENAS UM ITEM (spr_mana)
//var tamanho_max_item = 28;

//// pega tamanho do sprite
//var spr = spr_mana;
//var scale = tamanho_max_item / sprite_get_height(spr);

//// desenha centralizado no balão
//draw_sprite_ext(
//    spr,
//    0,
//    bx + largura_balao / 2,
//    by + altura_balao / 2,
//    scale,
//    scale,
//    0,
//    c_white,
//    1
//);