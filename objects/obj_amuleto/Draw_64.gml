if (amuleto_aberto)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2; 

    draw_sprite_ext(
        spr_fundo_amuleto,
        10,
        cx,
        cy,
        0.6,
        0.6,
        0,
        c_white,
        1
    );

    // =========================
    // CONFIGURAÇÃO
    // =========================

    var largura = display_get_gui_width();
    var altura = display_get_gui_height();


    // =========================
	// GABARITO
	// =========================

	// Fundo verde translúcido
	draw_set_color(c_green);
	draw_set_alpha(0.25);

	draw_rectangle(
	    largura * 0.348,
	    altura * 0.22,
	    largura * 0.648,
	    altura * 0.278,
	    false
	);

	draw_set_alpha(1);
	draw_set_color(c_white);

	for (var i = 0; i < 3; i++)
	{
	    var info = global.info_minigame[| i];

	    scr_gerar_fonte(
	        info.texto,
	        largura * info.x,
	        altura * info.y,
	        info.variacao,
	        c_white,
	        fa_center,
	        "",
	        global.digitado,
	        false
	    );

	    // =========================
		// SPR_CERTO
		// =========================

		var selecionado = false;

		for (var j = 0; j < array_length(selecionados); j++)
		{
			// Compara com a palavra original do gabarito
			if (selecionados[j] == gabarito[| i])
			{
			    selecionado = true;
			    break;
			}
		}

		if (selecionado)
		{
			draw_sprite_ext(
			    spr_certo,
			    0,
			    largura * info.x,
			    altura * info.y + 8,
			    0.14,
			    0.14,
			    0,
			    c_white,
			    1
			);
		}
	}

    // =========================
    // INTENÇÕES E DOMÍNIOS
    // =========================

    var total_acoes = ds_list_size(global.info_minigame);

    for (var i = 3; i < total_acoes; i++)
    {
        var info = global.info_minigame[| i];

        var bloqueada = false;
		
		if (variable_struct_exists(info, "desenho"))
		{
		    if (info.desenho == "obj_linha")
		    {
		        draw_set_color(c_white);
		        draw_set_alpha(0.55);

		        draw_line(
		            largura * info.x,
		            altura * info.y,
		            largura * info.x,
		            altura * 0.70
		        );
				
				draw_set_alpha(1);
				continue
		    }
		}

        // =================================
        // INTENÇÃO
        // =================================

        var eh_intencao = false;

        for (var j = 0; j < ds_list_size(intencoes); j++)
        {
            if (intencoes[| j] == info.texto)
            {
                eh_intencao = true;
                break;
            }
        }


        // =================================
        // BLOQUEIA INTENÇÕES APÓS 2
        // =================================

        if (eh_intencao)
        {
            if (array_length(selecionados) >= 2)
            {
                var ja_selecionada = false;

                for (var j = 0; j < array_length(selecionados); j++)
                {
                    if (selecionados[j] == info.texto)
                    {
                        ja_selecionada = true;
                        break;
                    }
                }

                if (!ja_selecionada)
                {
                    bloqueada = true;
                }
            }
        }


        // =================================
        // DESENHA
        // =================================

        scr_gerar_fonte(
            info.texto,
            largura * info.x,
            altura * info.y,
            info.variacao,
            c_white,
            fa_center,
            info.acao,
            global.digitado,
            bloqueada
        );
    }
	
	// =========================
	// BARRA DE TEMPO
	// =========================

	// Mesma largura da UI do amuleto
	var barra_largura = sprite_get_width(spr_fundo_amuleto) * 0.48;
	var barra_altura = 18;

	var perc = clamp(
	    tempo.correndo / tempo.max,
	    0,
	    1
	);

	// Centralizada horizontalmente
	var bx_barra = cx - barra_largura * 0.5;

	// Coloca a barra no pé da sprite
	var altura_sprite = sprite_get_height(spr_fundo_amuleto);
	var by_barra = cy - barra_altura * 0.5 + 272;



	// =========================
	// FUNDO
	// =========================

	draw_set_color(c_black);
	draw_set_alpha(0.8);

	draw_rectangle(
	    bx_barra - 2,
	    by_barra - 2,
	    bx_barra + barra_largura + 2,
	    by_barra + barra_altura + 2,
	    false
	);


	// =========================
	// PREENCHIMENTO
	// =========================

	draw_set_color(c_yellow);
	draw_set_alpha(1);

	draw_rectangle(
	    bx_barra,
	    by_barra,
	    bx_barra + barra_largura * perc,
	    by_barra + barra_altura,
	    false
	);

	draw_set_color(c_white);
	draw_set_alpha(1);
}
