// Fundo escuro
lista = info_menu
draw_set_font(global.fonte);

if(global.estado_atual_jogo == ESTADO_JOGO.MENU){
	draw_set_color(c_black);
	draw_set_alpha(0.1);
	draw_rectangle(0, 0, room_width, room_height, false);

	draw_set_alpha(1);

	lista = info_menu
	
	if(apagar_progresso == true){
		lista = info_jogo_progresso
		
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
		}
}

if(global.estado_atual_jogo == ESTADO_JOGO.MENU_FASES){
	lista = info_menu_fases
}

if(global.estado_atual_jogo == ESTADO_JOGO.MENU_AJUSTES){
	lista = info_menu_ajustes
}

if(global.estado_atual_jogo == ESTADO_JOGO.MENU_ESTATISTICAS){
	lista = info_menu_estatisticas
}

if (global.estado_atual_jogo == ESTADO_JOGO.MENU_CREDITOS)
{
    lista = info_menu_creditos;
}

if (global.estado_atual_jogo == ESTADO_JOGO.MENU_GUIA)
{
    lista = info_menu_guia
}

var w = display_get_gui_width();
var h = display_get_gui_height();

for (var i = 0; i < ds_list_size(lista); i++)
{
    var item = lista[| i];

    var texto = item.texto;
	var draw_x = item.x * w;
	var draw_y = item.y * h;
		
	var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
	var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
	var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
	var eh_opcao = variable_struct_exists(item, "acao");

	draw_set_alpha(bloqueada ? 0.7 : 1);
		
	if(variable_struct_exists(item, "desenho") && visivel){
		
		//var objetivo = global.fases[global.fase_atual].mana_objetivo;
		//var mana = global.estado_fase.mana_pego;

		//if (mana == 0)
		//{
		//	mana = mana_visual;
		//}

		//mana = clamp(mana, 0, objetivo);
	
		if (global.estado_atual_jogo = ESTADO_JOGO.MENU_ESTATISTICAS && item.desenho == "obj_mana")
        {	   

			draw_sprite_ext(
				spr_mana_obj,
				0,
				draw_x,
				draw_y,
				0.08,
				0.1,
				0,
				c_white,
				1
			);
				
			scr_gerar_fonte(
	            string("0") + "/" + string("0"),
	            draw_x + 12,
	            draw_y - 10,
				TIPO_FONTE.SUBTITULO,
				c_black
	        );
        }
		else{
			var escala = 0.07
			if(item.desenho == spr_logo) escala = 0.13
		
			//if(string_pos("seta", sprite_get_name(item.desenho)) > 0) escala = 0.07;
			draw_sprite_ext(item.desenho, 0, draw_x, draw_y, escala, escala, 0, c_white, 1);
		}
	}

    // ===============================
    // TEXTO DIGITÁVEL
    // ===============================
    if (eh_opcao && visivel)
	{
		var alvo = item.acao;
		var len = string_length(global.digitado);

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
			bloqueada
		);
	} else if (visivel)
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
	draw_set_colour(c_white)
}


if (global.estado_atual_jogo == ESTADO_JOGO.MENU_GUIA
    && ds_list_size(info_menu_guia_conteudo) > 0)
{
    // =====================================================
    // CONFIGURAÇÕES
    // =====================================================

    var x_conteudo = 0.53 * w;
    var x_max = global.fonte == fnt_primaria ? 0.8 * w : 0.9 * w;

    var largura_max = x_max - x_conteudo;
    var centro_x = 0.71 * w;

    // Cursor vertical em PIXELS
    var y_ = 0.21 * h;

    // Espaçamentos
    var espacamento_desenho = 0.035 * h;
    var espacamento_indicadores = 0.035 * h;
    var espacamento_linha = 0.03 * h;
    var espacamento_paragrafo = 0.02 * h;

    var escala_indicador = 0.1;


    // =====================================================
    // 1. TÍTULO
    // =====================================================

    for (var i = 0;
         i < ds_list_size(info_menu_guia_conteudo);
         i++)
    {
        var item = info_menu_guia_conteudo[| i];

        if (variable_struct_exists(item, "texto"))
        {
            scr_gerar_fonte(
                item.texto,
                item.x * w,
                item.y * h,
                item.variacao,
                c_black,
                fa_center
            );
        }
    }


    // =====================================================
    // 2. LOCALIZA OS DADOS
    // =====================================================

    var dados_desenho = undefined;
    var dados_indicadores = undefined;
    var dados_conteudo = [];

    for (var i = 0;
         i < ds_list_size(info_menu_guia_conteudo);
         i++)
    {
        var item = info_menu_guia_conteudo[| i];

        if (!variable_struct_exists(item, "campo"))
            continue;

        switch (item.campo)
        {
            case "desenho":
                dados_desenho = item.valor;
            break;

            case "indicadores":
                dados_indicadores = item.valor;
            break;

            case "conteudo":
                dados_conteudo = item.valor;
            break;
        }
    }
    
    
    
    // =====================================================
    // 3. DESENHO PRINCIPAL
    // =====================================================

    if (is_array(dados_desenho))
    {
        var sprites = [];
        var escalas = [];

        // Organiza as sprites
        for (var i = 0; i < array_length(dados_desenho); i++)
        {
            var desenho = dados_desenho[i];

            var sprite = desenho.sprite;
            var escala = desenho.scale;

            if (is_array(sprite))
            {
                for (var s = 0; s < array_length(sprite); s++)
                {
                    array_push(sprites, sprite[s]);
                    array_push(escalas, escala);
                }
            }
            else
            {
                array_push(sprites, sprite);
                array_push(escalas, escala);
            }
        }

        // ---------------------------------------------
        // Calcula as dimensões considerando o SCALE
        // ---------------------------------------------

        var largura_total = 0;
        var maior_altura = 0;

        for (var i = 0; i < array_length(sprites); i++)
        {
            var sprite = sprites[i];
            var escala = escalas[i];

            var largura =
                (sprite_get_bbox_right(sprite)
                - sprite_get_bbox_left(sprite)) * escala;

            var altura =
                (sprite_get_bbox_bottom(sprite)
                - sprite_get_bbox_top(sprite)) * escala;

            largura_total += largura;

            maior_altura = max(maior_altura, altura);
        }

        // Espaçamento horizontal
        var espacamento = 0.02 * w;

        largura_total +=
            espacamento * max(0, array_length(sprites) - 1);

        // Centraliza o conjunto
        var x_atual = centro_x - largura_total * 0.5;

        // Ponto inicial do topo das sprites
        var y_inicio = y_;
		if(is_array(dados_indicadores)) y_inicio = y_ + 0.08 * h;

        // Identifica onde os pés terminam
        var y_pes = y_inicio;

        // ---------------------------------------------
        // Desenha as sprites
        // ---------------------------------------------

        for (var i = 0; i < array_length(sprites); i++)
        {
            var sprite = sprites[i];
            var escala = escalas[i];

            var bbox_left_ = sprite_get_bbox_left(sprite);
            var bbox_top_ = sprite_get_bbox_top(sprite);
            var bbox_right_ = sprite_get_bbox_right(sprite);
            var bbox_bottom_ = sprite_get_bbox_bottom(sprite);

            var largura =
                (bbox_right_ - bbox_left_) * escala;

            var altura =
                (bbox_bottom_ - bbox_top_) * escala;

            // Considera a origem REAL da sprite
            var origem_x = sprite_get_xoffset(sprite);
            var origem_y = sprite_get_yoffset(sprite);

            // Alinha o topo da sprite ao ponto inicial
            var x_sprite =
                x_atual - (bbox_left_ - origem_x) * escala;

            var y_sprite =
                y_inicio - (bbox_top_ - origem_y) * escala;

            draw_sprite_ext(
                sprite,
                0,
                x_sprite,
                y_sprite,
                escala,
                escala,
                0,
                c_white,
                1
            );

            // Atualiza a posição dos pés
            y_pes = max(y_pes, y_inicio + altura);

            x_atual += largura + espacamento;
        }

        // ---------------------------------------------
        // Próximo elemento começa depois dos pés
        // ---------------------------------------------

        y_ = y_pes + espacamento_desenho;
    }


    // =====================================================
    // 4. INDICADORES (MANA E PACIÊNCIA)
    // =====================================================

    if (is_array(dados_indicadores))
    {
        var quantidade = array_length(dados_indicadores);

        var espacamento_icones = 0.04 * w;

        var escalas_indicadores = [];
        var larguras_indicadores = [];
        var alturas_indicadores = [];

        var largura_total = 0;
        var maior_altura = 0;

        // ---------------------------------------------
        // Calcula as dimensões reais dos indicadores
        // ---------------------------------------------

        for (var i = 0; i < quantidade; i++)
        {
            var sprite = dados_indicadores[i].sprite;

            var escala = (sprite == spr_paciencia)
                ? 0.7
                : escala_indicador;

            var largura =
                sprite_get_width(sprite) * escala;

            var altura =
                sprite_get_height(sprite) * escala;

            array_push(escalas_indicadores, escala);
            array_push(larguras_indicadores, largura);
            array_push(alturas_indicadores, altura);

            largura_total += largura;

            maior_altura = max(maior_altura, altura);
        }

        // Espaçamento entre os indicadores
        largura_total +=
            espacamento_icones * max(0, quantidade - 1);

        // ---------------------------------------------
        // Centraliza o conjunto na página
        // ---------------------------------------------

        var x_atual = centro_x - largura_total * 0.5;

        // ---------------------------------------------
        // Desenha os indicadores
        // ---------------------------------------------

        for (var i = 0; i < quantidade; i++)
        {
            var indicador = dados_indicadores[i];

            var sprite = indicador.sprite;
            var escala = escalas_indicadores[i];

            var largura = larguras_indicadores[i];
            var altura = alturas_indicadores[i];

            var x_centro = x_atual + largura * 0.5;

            // Considera a origem da sprite
            var origem_x = sprite_get_xoffset(sprite);
            var origem_y = sprite_get_yoffset(sprite);

            draw_sprite_ext(
                sprite,
                0,
                x_centro + (largura * 0.5 - origem_x * escala),
                y_ + (maior_altura * 0.5 - altura * 0.5)
                    + (altura * 0.5 - origem_y * escala),
                escala,
                escala,
                0,
                c_white,
                1
            );

            // Porcentagem
            scr_gerar_fonte(
                indicador.texto,
                x_centro,
                y_ + maior_altura + 0.005 * h,
                TIPO_FONTE.INFORMACAO,
                c_black,
                fa_center
            );

            x_atual += largura + espacamento_icones;
        }

        // Reserva espaço para os indicadores
        y_ += maior_altura;
        y_ += 0.03 * h;
        y_ += espacamento_indicadores;
    }


    // =====================================================
    // 5. CONTEÚDO EM TEXTO
    // =====================================================

    if (is_array(dados_conteudo))
    {
        for (var i = 0;
             i < array_length(dados_conteudo);
             i++)
        {
            var texto = string(dados_conteudo[i]);

            draw_set_font(global.fonte);

            var palavras = string_split(texto, " ");

            var linha = "";

            for (var k = 0;
                 k < array_length(palavras);
                 k++)
            {
                var palavra = palavras[k];

                var teste = (linha == "")
                    ? palavra
                    : linha + " " + palavra;

                if (string_width(teste) <= largura_max)
                {
                    linha = teste;
                }
                else
                {
                    if (linha != "")
                    {
                        scr_gerar_fonte(
                            linha,
                            x_conteudo,
                            y_,
                            TIPO_FONTE.INFORMACAO,
                            c_black,
                            fa_left
                        );

                        y_ += espacamento_linha;
                    }

                    linha = palavra;
                }
            }

            if (linha != "")
            {
                scr_gerar_fonte(
                    linha,
                    x_conteudo,
                    y_,
                    TIPO_FONTE.INFORMACAO,
                    c_black,
                    fa_left
                );

                y_ += espacamento_linha;
            }

            y_ += espacamento_paragrafo;
        }
    }


    draw_set_colour(c_white);
    draw_set_alpha(1);
}


// =====================================================
// ENTER - CRÉDITOS
// =====================================================

if (global.estado_atual_jogo == ESTADO_JOGO.MENU_CREDITOS)
{
    w = display_get_gui_width();
    h = display_get_gui_height();

    // Fade suave entre 0.25 e 1
    var alpha_enter = 0.625 + sin(current_time / 500) * 0.375;

    draw_sprite_ext(
        spr_enter,
        0,
        w * 0.93, 
        h * 0.90,
        0.08,
        0.08,
        0,
        c_white,
        alpha_enter
    );
}
