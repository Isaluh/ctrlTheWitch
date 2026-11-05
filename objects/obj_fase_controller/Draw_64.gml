var estado = global.estado_atual_jogo;

if (estado == ESTADO_JOGO.INICIO_FASE 
|| estado == ESTADO_JOGO.FIM_FASE 
|| estado == ESTADO_JOGO.PAUSE)
{
    var w = display_get_gui_width();
    var h = display_get_gui_height();
    var cx = w * 0.5;
    var cy = h * 0.5;

    // Fundo escuro
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_rectangle(0, 0, w, h, false);
    draw_set_alpha(1);

    // Sprite
    var scale = 0.5; 
    draw_sprite_ext(spr_tela_info_fase, 0, cx, cy, scale, scale, 0, c_white, 1);

    draw_set_font(fnt_primaria);

    // ===============================
    // ESCOLHER LAYOUT
    // ===============================
    var lista_info;

    if (estado == ESTADO_JOGO.INICIO_FASE)
        lista_info = info_inicio_fase;
    else if (estado == ESTADO_JOGO.FIM_FASE)
        lista_info = info_fim_fase;
    else if (estado == ESTADO_JOGO.PAUSE)
        lista_info = info_pause_fase;

    // ===============================
    // DESENHAR ELEMENTOS
    // ===============================
    for (var i = 0; i < ds_list_size(lista_info); i++)
    {
        var item = lista_info[| i];

        var texto = item.texto;
        var draw_x = item.x * w;
        var draw_y = item.y * h;

		var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
        var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
        var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
        var eh_opcao = variable_struct_exists(item, "acao");

        draw_set_alpha(bloqueada ? 0.7 : 1);

        // ===============================
        // DESENHOS ESPECIAIS (ex: barra)
        // ===============================
        if (variable_struct_exists(item, "desenho") && visivel)
        {
			var objetivo = global.fases[global.fase_atual].mana_objetivo;
			var mana;
            if (item.desenho == "obj_mana")
            {	   
				if (global.estado_fase.mana_pego == 0)
				    mana = clamp(mana_visual, 0, objetivo);
				else
				    mana = clamp(global.estado_fase.mana_pego, 0, objetivo);

				// Ícone
				var escala = 0.12;

				draw_sprite_ext(
				    spr_mana_obj,
				    0,
				    draw_x,
				    draw_y,
				    escala,
				    escala,
				    0,
				    c_white,
				    1
				);
				
				scr_gerar_fonte(
	                string(mana) + "/" + string(objetivo),
	                draw_x + 12,
	                draw_y - 10,
					TIPO_FONTE.SUBTITULO,
					c_black
	            );
            }
			else if(item.desenho == "obj_mana_cortados"){
				
				// ===============================
				// Metas de recompensa
				// ===============================
				var espacamento = 60;

				var metas = [
				    ceil(objetivo / 3),
				    ceil(objetivo * 2 / 3),
				    objetivo
				];

				for (var o = 0; o < 3; o++)
				{
				    var xx = (draw_x + (o - 1) * espacamento) - 10;
				    var atingiu = mana >= metas[o];

				    draw_sprite_ext(
				        spr_mana,
				        0,
				        xx,
				        draw_y,
				        0.11,
				        0.11,
				        0,
				        c_white,
				        1
				    );

				    scr_gerar_fonte(
				        string(metas[o]),
				        xx + 26,
				        draw_y - 10,
				        TIPO_FONTE.SUBTITULO,
				        c_black,
				        fa_center,
						"",
						"",
						!atingiu
				    );
				}
			}
        }
		
		

        // ===============================
        // TEXTO / OPÇÕES
        // ===============================
        if (eh_opcao && visivel)
        {
            var alvo = item.acao;
            var match = (string_pos(global.digitado, alvo) > 0);

            scr_gerar_fonte(
                texto,
                draw_x,
                draw_y,
				variacao,
                variable_struct_exists(item, "color") ? item.color : c_white,
                variable_struct_exists(item, "align") ? item.align : fa_center,
				variable_struct_exists(item, "acao") ? item.acao : "",
                match ? global.digitado : "",
                bloqueada,
				estado == ESTADO_JOGO.PAUSE ? 0.05 : 0.5
            );
        }
        else if (visivel)
        {
            scr_gerar_fonte(
                texto,
                draw_x,
                draw_y,
				variacao,
                variable_struct_exists(item, "color") ? item.color : c_white,
                variable_struct_exists(item, "align") ? item.align : fa_center
            );
        }

        draw_set_alpha(1);
    }

    // reset
    draw_set_color(c_white);
    draw_set_halign(fa_left);
}

if (estado == ESTADO_JOGO.COMPRA)
{
	var w = display_get_gui_width();
    var h = display_get_gui_height();

    // Fundo escuro
    draw_set_alpha(0.2);
    draw_set_color(c_black);
    draw_rectangle(0, 0, w, h, false);

    var lista_info = info_compra_fase;

    // ===============================
    // DESENHAR ELEMENTOS
    // ===============================
    for (var i = 0; i < ds_list_size(lista_info); i++)
    {
        var item = lista_info[| i];

        var texto = item.texto;
        var draw_x = item.x * w;
        var draw_y = item.y * h;

		var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
		var color = variable_struct_exists(item, "color") ? item.color : c_black;
        var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
        var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
        var eh_opcao = variable_struct_exists(item, "acao");

        draw_set_alpha(bloqueada ? 0.7 : 1);
		
		if (variable_struct_exists(item, "desenho") && visivel)
        {
            if (item.desenho == "mana" && texto != "")
            {	   
				draw_set_font(fnt_primaria);

		        // ===============================
		        // POSIÇÃO DO FIM DO TEXTO
		        // ===============================

		        var largura_texto = string_width(texto);

		        // Como o texto está centralizado
		        var fim_texto = draw_x + largura_texto * 0.5;

		        // ===============================
		        // SPRITE
		        // ===============================

		        var escala_mana = 0.09;
		        var sprite_w = sprite_get_width(spr_mana) * escala_mana;

		        var espacamento = 15;

		        var mana_x =
		            fim_texto +
		            espacamento +
		            sprite_w * 0.5;

		        var mana_y = draw_y + 4;

		        draw_sprite_ext(
		            spr_mana,
		            0,
		            mana_x,
		            mana_y + 2,
		            escala_mana,
		            escala_mana,
		            0,
		            c_white,
		            1
		        );

		        // ===============================
		        // FECHAMENTO ]
		        // ===============================

		        var fecha_x =
		            mana_x +
		            sprite_w * 0.5 +
		            espacamento;

		        if(bloqueada)
					draw_set_color(make_color_rgb(150,150,150));
				else
					draw_set_color(color);
				
		        draw_text(
		            fecha_x - 10,
		            draw_y,
		            "]"
		        );
				
				draw_set_color(color);
			}
			else if (item.desenho == "obj_mana")
			{	   
			    // ===============================
			    // Ícone
			    // ===============================
			    var escala = 0.12;

			    var sprite_w = sprite_get_width(spr_mana_obj) * escala;
			    var sprite_h = sprite_get_height(spr_mana_obj) * escala;

			    var padding = 4;
			    var raio = 6;

			    // ===============================
			    // FUNDO ARREDONDADO
			    // ===============================
			    draw_set_color(make_color_rgb(206, 177, 163));
			    draw_set_alpha(1);

			    draw_roundrect(
			        draw_x - sprite_w * 0.5 - padding,
			        draw_y - sprite_h * 0.5 - padding,
			        draw_x + sprite_w * 0.5 + padding,
			        draw_y + sprite_h * 0.5 + padding,
			        false
			    );

			    // ===============================
			    // SPRITE
			    // ===============================
			    draw_set_color(c_white);

			    draw_sprite_ext(
			        spr_mana_obj,
			        0,
			        draw_x,
			        draw_y,
			        escala,
			        escala,
			        0,
			        c_white,
			        1
			    );

			    // ===============================
			    // VALOR
			    // ===============================
			    scr_gerar_fonte(
			        global.mana_compra,
			        draw_x + 12,
			        draw_y - 10,
			        TIPO_FONTE.SUBTITULO,
			        c_black
			    );
			}

		}

        // ===============================
        // TEXTO / OPÇÕES
        // ===============================
        if (eh_opcao && visivel)
        {
            var alvo = item.acao;
            var match = (string_pos(global.digitado, alvo) > 0);

            scr_gerar_fonte(
                texto,
                draw_x,
                draw_y,
				variacao,
				color,
				fa_center,
				variable_struct_exists(item, "acao") ? item.acao : "",
                match ? global.digitado : "",
                bloqueada
            );
        }
        else if (visivel)
        {
            scr_gerar_fonte(
                texto,
                draw_x,
                draw_y,
				variacao,
				color
            );
        }

        draw_set_alpha(1);
    }

    // reset
    draw_set_color(c_white);
    draw_set_halign(fa_left);
	
	if (janela_melhoria != noone)
	{
		var cx = w * 0.5;
		var cy = h * 0.5;
		
		draw_set_alpha(0.5);
	    draw_set_color(c_black);
	    draw_rectangle(0, 0, w, h, false);
	
		// Sprite
		var scale = 0.5; 
		draw_sprite_ext(spr_tela_info_fase, 0, cx, cy, scale, scale, 0, c_white, 1);

		draw_set_font(fnt_primaria);
		draw_set_valign(fa_middle);

		// ===============================
		// ESCOLHER LAYOUT
		// ===============================
		var lista_info2 = info_item_compra

		// ===============================
		// DESENHAR ELEMENTOS
		// ===============================
		for (var i = 0; i < ds_list_size(lista_info2); i++)
		{
			var item = lista_info2[| i];

			var texto = item.texto;
			var draw_x = item.x * w;
			var draw_y = item.y * h;

			var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
			var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
			var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
			var eh_opcao = variable_struct_exists(item, "acao");

			draw_set_alpha(bloqueada ? 0.7 : 1);
			
			if (variable_struct_exists(item, "desenho") && visivel)
			{
				var xx = item.x * display_get_gui_width();
				var yy = item.y * display_get_gui_height();

				switch (item.desenho)
				{
				    case "mana":
				        draw_sprite_ext(
				            spr_mana,
				            0,
				            xx,
				            yy,
				            0.11, 0.11,      // escala x/y
				            0,         // rotação
				            c_white,
				            1          // alpha
				        );
				        break;
				}
			}

			// ===============================
			// TEXTO / OPÇÕES
			// ===============================
			if (eh_opcao && visivel)
			{
			    var alvo = item.acao;
			    var match = (string_pos(global.digitado, alvo) > 0);

			    scr_gerar_fonte(
			        texto,
			        draw_x,
			        draw_y,
					variacao,
					variable_struct_exists(item, "color") ? item.color : c_white,
					fa_center,
					variable_struct_exists(item, "acao") ? item.acao : "",
			        match ? global.digitado : "",
			        bloqueada,
					0.05
			    );
			}
			else if (visivel)
			{
			    scr_gerar_fonte(
			        texto,
			        draw_x,
			        draw_y,
					variacao,
					variable_struct_exists(item, "color") ? item.color : c_white
			    );
			}

			draw_set_alpha(1);
		}

		// reset
		draw_set_color(c_white);
		draw_set_halign(fa_left);
	}
}

if (fim) {
    var spr = spr_obrigadoJogar;

    // Dimensões da tela
    var largura_tela = display_get_gui_width();
    var altura_tela = display_get_gui_height();

    // Dimensões da sprite
    var largura_spr = sprite_get_width(spr);
    var altura_spr = sprite_get_height(spr);

    // Escala para cobrir a tela inteira
    var escala = max(
        largura_tela / largura_spr,
        altura_tela / altura_spr
    );

    // Centro da tela
    var centro_x = largura_tela / 2;
    var centro_y = altura_tela / 2;

    // Desenhar pelo centro da sprite
    draw_sprite_ext(
        spr,
        0,
        centro_x,
        centro_y,
        escala,
        escala,
        0,
        c_white,
        1
    );
	
	var alpha_enter = 0.625 + sin(current_time / 800) * 0.375;

	draw_sprite_ext(
	    spr_enter,
	    0,
	    largura_tela * 0.93,
	    altura_tela * 0.90,
	    0.08,
	    0.08,
	    0,
	    c_white,
	    alpha_enter
	);

	draw_set_alpha(1);
}