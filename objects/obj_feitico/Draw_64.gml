if (feitico_aberto)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2; 

    draw_sprite_ext(
        spr_fundo_feitico,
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

    var total_pontos = ds_list_size(global.info_minigame);
    var progresso = array_length(selecionados);

    // Padrao sorteado no fazer_acao()
    var padrao = gabarito[| 0];
    var conexoes = padrao.conexoes;

    // Cores
    var cor_linha = make_color_rgb(100, 100, 110);
    var cor_verde = make_color_rgb(50, 255, 120);
    var cor_destaque = make_color_rgb(133,95,226);
    var cor_ponto = make_color_rgb(35, 35, 45);

     // =========================
    // LINHAS DO PADRAO
    // =========================

    draw_set_alpha(1);
    draw_set_color(cor_linha);

    for (var i = 0; i < array_length(conexoes); i++)
    {
        var conexao = conexoes[i];

        var ponto_a = global.info_minigame[| conexao[0]];
        var ponto_b = global.info_minigame[| conexao[1]];

        var x1 = largura * ponto_a.x;
        var y1 = altura * ponto_a.y;

        var x2 = largura * ponto_b.x;
        var y2 = altura * ponto_b.y;

        draw_line_width(x1, y1, x2, y2, 3);
    }

    // =========================
    // LINHAS VERDES
    // =========================

    for (var i = 0; i < array_length(conexoes); i++)
    {
        var conexao = conexoes[i];

        var indice_a = conexao[0];
        var indice_b = conexao[1];

        // Os dois pontos precisam ter sido acertados.
        if (indice_a < progresso && indice_b < progresso)
        {
            var ponto_a = global.info_minigame[| indice_a];
            var ponto_b = global.info_minigame[| indice_b];

            var x1 = largura * ponto_a.x;
            var y1 = altura * ponto_a.y;

            var x2 = largura * ponto_b.x;
            var y2 = altura * ponto_b.y;

            // Brilho sutil
            draw_set_color(cor_verde);
            draw_set_alpha(0.15);

            draw_line_width(x1, y1, x2, y2, 7);

            // Linha principal
            draw_set_alpha(1);

            draw_line_width(x1, y1, x2, y2, 3);
        }
    }

    // =========================
    // PONTOS E LETRAS
    // =========================

    for (var i = 0; i < total_pontos; i++)
    {
        var info = global.info_minigame[| i];

        var pos_x = largura * info.x;
        var pos_y = altura * info.y;

        var concluido = (i < progresso);
        var proximo = (i == progresso);

        // =========================
        // PONTO PEQUENO
        // =========================

        if (concluido)
        {
            draw_set_color(cor_verde);
        }
        else if (proximo)
        {
            draw_set_color(cor_destaque);
        }
        else
        {
            draw_set_color(cor_linha);
        }

        draw_set_alpha(1);

        // Contorno discreto
        draw_circle(pos_x, pos_y, 7, false);

        // Miolo
        draw_circle(pos_x, pos_y, 3, true);

        // =========================
        // LETRA AO LADO DO PONTO
        // =========================

        var deslocamento_x = 11;
        var deslocamento_y = 10;

        // Alterna a posicao para nao concentrar
        // todas as letras no mesmo lado.
        if (i mod 2 == 1)
        {
            deslocamento_x = -11;
        }

        var cor_letra = c_white;

        if (concluido)
        {
            cor_letra = cor_verde;
        }
        else if (proximo)
        {
            cor_letra = cor_destaque;
        }

        scr_gerar_fonte(
            info.texto,
            pos_x + deslocamento_x,
            pos_y + deslocamento_y,
            info.variacao,
            cor_letra,
            fa_center,
            info.texto,
            global.digitado,
            concluido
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
	var by_barra = cy - barra_altura * 0.5 + 200;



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
