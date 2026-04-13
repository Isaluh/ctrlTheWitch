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


if (balao.visivel)
{
    var largura_balao = 150;
    var altura_balao  = 92;

    // =========================
    // OFFSET (ACIMA DA CABEÇA)
    // =========================
    var offset_cabeca = 90;

    var by = y - altura_balao - offset_cabeca;
    var bx = x - largura_balao / 2;

    // =========================
    // BALÃO
    // =========================
    draw_sprite_stretched(
        spr_balao_pedido,
        0,
        bx,
        by,
        largura_balao,
        altura_balao
    );

    // =========================
    // MANA (CENTRALIZADO E ESCALADO)
    // =========================
    var escala_mana = 28 / sprite_get_height(spr_mana);

    draw_sprite_ext(
        spr_mana,
        0,
        bx + largura_balao / 2,
        by + altura_balao / 2,
        escala_mana,
        escala_mana,
        0,
        c_white,
        1
    );

    // =========================
    // BARRA DE PACIÊNCIA
    // =========================
    var barra_largura = 60;
    var barra_altura  = 8;

    var offset_y_barra = by + altura_balao + 5;

    var perc = clamp(
        tempo.correndo / tempo.max,
        0, 1
    );

    var bx_barra = x - barra_largura / 2;
    var by_barra = offset_y_barra;

    draw_set_color(c_black);
    draw_rectangle(
        bx_barra - 1, by_barra - 1,
        bx_barra + barra_largura + 1,
        by_barra + barra_altura + 1,
        false
    );

    draw_set_color(c_yellow);
    draw_rectangle(
        bx_barra,
        by_barra,
        bx_barra + barra_largura * perc,
        by_barra + barra_altura,
        false
    );

    draw_set_color(c_white);
}