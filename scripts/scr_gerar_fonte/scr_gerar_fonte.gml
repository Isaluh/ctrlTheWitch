function scr_gerar_fonte(_text, _x, _y, _variacao, _color = c_white, _alinhamento = fa_center, _acao = "", _digitado = "", _bloqueada = false){

	var font = fnt_primaria;
    var color = c_white;
	var alinhamento = _alinhamento
    var contorno = false;
	var spacing = (global.fonte == fnt_primaria) ? 2 : 0;

    if (_variacao == TIPO_FONTE.TITULO)
    {
        //fonte maior + preto + maiusculo
        font = (global.fonte == fnt_primaria) ? fnt_primaria_titulo : fnt_secundaria_titulo;
        color = (_color != c_white) ? _color : c_black;
        _text = string_upper(_text);
    }
    else if (_variacao == TIPO_FONTE.SUBTITULO)
    {
        //fonte normal + preto
        font = (global.fonte == fnt_primaria) ? fnt_primaria : fnt_secundaria;
        alinhamento = _alinhamento;
        color = (_color != c_white) ? _color : c_black;
    }
    else if (_variacao == TIPO_FONTE.INFORMACAO)
    {
        //fonte pequena + cinza
        font = (global.fonte == fnt_primaria) ? fnt_primaria_info : fnt_secundaria_info;
        alinhamento = fa_right;
        color = make_color_rgb(90,90,90);
    }
    else if (_variacao == TIPO_FONTE.ACAO)
    {
        //fonte normal + azul + contorno
        font = (global.fonte == fnt_primaria) ? fnt_primaria : fnt_secundaria;
        color = (_color != c_white) ? _color : c_white;
        contorno = true;
    }
	
	show_debug_message(string(_text) + " -> " + string(_alinhamento == fa_left))

    draw_set_font(font);

    // =========================
    // LARGURA TOTAL
    // =========================
    var largura_total = 0;

    for (var i = 1; i <= string_length(_text); i++)
    {
        largura_total += string_width(string_char_at(_text, i));

        if (i < string_length(_text))
            largura_total += spacing;
    }

    // =========================
    // ALINHAMENTO
    // =========================
    var x_atual = _x;

    if (alinhamento == fa_center)
        x_atual -= largura_total * 0.5;
    else if (alinhamento == fa_right)
        x_atual -= largura_total;

    var x_inicio = x_atual;

    // =========================
    // AÇÃO (POSIÇÃO NO TEXTO)
    // =========================
    var pos_acao = (_acao != "") ? string_pos(_acao, _text) : 0;
    var len_acao = string_length(_acao);
    var fim_acao = pos_acao + len_acao - 1;

    var digitado_len = string_length(_digitado);

    // =========================
    // DESENHO LETRA POR LETRA
    // =========================
    for (var i = 1; i <= string_length(_text); i++)
    {
        var letra = string_char_at(_text, i);
        var largura = string_width(letra);

        var eh_acao = (pos_acao > 0 && i >= pos_acao && i <= fim_acao);

        // =========================
        // BLOQUEADO
        // =========================
		//&& eh_acao
        if (_bloqueada)
        {
            draw_set_color(make_color_rgb(150,150,150));
            draw_text(x_atual, _y, letra);
        }
        else
        {
            // =========================
            // CONTORNO (AÇÃO)
            // =========================
            if (contorno && eh_acao)
            {
                draw_set_color(make_color_rgb(133,95,226));
				//make_color_rgb(70,210,255)

                draw_text(x_atual-1, _y, letra);
                draw_text(x_atual+1, _y, letra);
                draw_text(x_atual, _y-1, letra);
                draw_text(x_atual, _y+1, letra);
            }

            // =========================
            // COR DA LETRA
            // =========================
            if (eh_acao && !_bloqueada)
            {
                var indice = i - pos_acao + 1;

                if (indice <= digitado_len &&
                    string_char_at(_digitado, indice) == string_char_at(_acao, indice))
                {
                    draw_set_color(make_color_rgb(133,95,226));
                }
                else
                {
                    draw_set_color(color);
                }
            }
            else
            {
                draw_set_color(color);
            }

            draw_text(x_atual, _y, letra);
        }

        x_atual += largura + spacing;
    }
	
	if (_bloqueada)
	{
	    var y_linha = _y + string_height(_text) * 0.5;

	    if (_acao == "")
	    {
	        // Risco no texto inteiro
	        draw_set_color(make_color_rgb(150,150,150));

	        draw_line(
	            x_inicio,
	            y_linha,
	            x_inicio + largura_total,
	            y_linha
	        );
	    }
	    else
	    {
	        // Seu código antigo
	        var largura_antes = 0;

	        for (var i = 1; i < pos_acao; i++)
	        {
	            largura_antes += string_width(string_char_at(_text, i)) + spacing;
	        }

	        var largura_acao = 0;

	        for (var i = pos_acao; i <= fim_acao; i++)
	        {
	            largura_acao += string_width(string_char_at(_text, i));

	            if (i < fim_acao)
	                largura_acao += spacing;
	        }

	        draw_set_color(make_color_rgb(150,150,150));

	        draw_line(
	            x_inicio + largura_antes,
	            y_linha,
	            x_inicio + largura_antes + largura_acao,
	            y_linha
	        );
	    }
	}
}