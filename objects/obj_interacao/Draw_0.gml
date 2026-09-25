if (!visivel) exit;

draw_self();

//var y_depth = (y + (sprite_get_height(sprite_index) * abs(image_yscale)) * 0.5 + tamanho_sobreposicao_bancada);

//draw_set_color(c_yellow);
//draw_circle(x, y, 4, false);

//draw_set_color(c_red);
//draw_circle(x, y_depth, 5, false);

//draw_set_color(c_lime);
//draw_line(x, y, x, y_depth);

//draw_set_color(c_white);
//draw_text(x + 8, y_depth, "depth=" + string(y_depth)
//);

if (tipo_interacao == TIPO_INTERACAO.ITEM)
{
	
	//VER AREA APROX
	//draw_set_color(c_fuchsia);
	//draw_set_alpha(0.4);
	//draw_circle(area_x, area_y, area_aprox, false);
	//draw_set_alpha(1);
	
    if (palavra.texto != "" && palavra.visivel)
    {
        draw_set_font(fnt_primaria);
        draw_set_valign(fa_top);

        // =============================
        // CONFIG
        // =============================
        var texto = palavra.texto;

        var largura_sprite = sprite_get_width(sprite_index) * abs(image_xscale);
		var altura_sprite  = sprite_get_height(sprite_index) * abs(image_yscale);

		var offset_x = sprite_get_xoffset(sprite_index) * abs(image_xscale);
		var offset_y = sprite_get_yoffset(sprite_index) * abs(image_yscale);

		// Limite superior real da sprite
		var topo_sprite = y - offset_y;

		// Espaçamento entre a sprite e a palavra
		var espacamento = 30;

		var draw_x = x + (largura_sprite / 2) - offset_x;
		var draw_y = topo_sprite - espacamento;

        var bloqueada = palavra.bloqueada;
        var eh_alvo = (global.alvo == id);
        var eh_candidata = (ds_list_find_index(global.palavras_validas, id) != -1);

        var cor_normal = c_white;

        draw_set_alpha(bloqueada ? 0.8 : 1);

        // =============================
        // PALAVRA ESPAÇADA
        // =============================
        scr_gerar_fonte(
            texto,
            draw_x,
            draw_y,
			TIPO_FONTE.ACAO,
			c_white,
			fa_center,
			texto,
            (eh_alvo || eh_candidata) ? global.digitado : "",
            bloqueada
        );
		
		if (em_fila)
		{
		    // Canto inferior direito da sprite
		    var direita_sprite = x + largura_sprite - offset_x;
		    var baixo_sprite = y + altura_sprite - offset_y;

		    draw_sprite_ext(
		        spr_estrela,
		        0,
		        direita_sprite - 12,
		        baixo_sprite - 18,
		        0.08,
		        0.08,
		        0,
		        c_white,
		        1
		    );
		}

        draw_set_alpha(1);
        draw_set_color(c_white);

        exit;
    }
	
	
}


if (tipo_interacao == TIPO_INTERACAO.NPC && balao.visivel)
{
    var escala = 0.3;

    var largura_balao = (sprite_get_width(spr_balao_pedido) - 10) * escala;
    var altura_balao  = sprite_get_height(spr_balao_pedido) * escala;

    var offset_cabeca = 80;

    var by = y - altura_balao - offset_cabeca;
    var bx = x - largura_balao / 2;

    draw_sprite_stretched(
        spr_balao_pedido,
        0,
        bx,
        by,
        largura_balao,
        altura_balao
    );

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

    // =============================
    // ⏳ BARRA
    // =============================
    var barra_largura = 60;
    var barra_altura  = 8;

    var offset_y_barra = by + altura_balao - 5;

    var perc = clamp(
        tempo.correndo / tempo.max,
        0,
        1
    );

    var bx_barra = x - barra_largura / 2;
    var by_barra = offset_y_barra;

    // fundo
    draw_set_color(c_black);

    draw_rectangle(
        bx_barra - 1,
        by_barra - 1,
        bx_barra + barra_largura + 1,
        by_barra + barra_altura + 1,
        false
    );

    // preenchimento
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

// =============================
// RESET
// =============================
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);