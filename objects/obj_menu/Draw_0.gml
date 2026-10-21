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
		var escala = 0.07
		if(item.desenho == spr_logo) escala = 0.13
		
		//if(string_pos("seta", sprite_get_name(item.desenho)) > 0) escala = 0.07;
		draw_sprite_ext(item.desenho, 0, draw_x, draw_y, escala, escala, 0, c_white, 1);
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
	}
	else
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
    // =========================================================
    // CONFIGURAÇÕES GERAIS
    // =========================================================

    var x_conteudo = 0.54;
    var x_max = 0.80;

    var centro_x = ((x_conteudo + x_max) * 0.5) * w;

    var y_conteudo = 0.21;

    var largura_max = (x_max - x_conteudo) * w;

    var escala_padrao = 0.1;

    var espacamento_sprite = 0.015 * w;
    var espacamento_desenho = 0.025;

    var espacamento_linha = 0.03;
    var espacamento_paragrafo = 0.02;


    // =========================================================
    // 1. TÍTULO
    // =========================================================

    for (var i = 0; i < ds_list_size(info_menu_guia_conteudo); i++)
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


    // =========================================================
    // 2. DESENHO PRINCIPAL
    // =========================================================
    //
    // TÍTULO
    //    ↓
    // SPRITE
    //    ↓
    // TEXTO
    //
    // =========================================================

    for (var i = 0; i < ds_list_size(info_menu_guia_conteudo); i++)
    {
        var item = info_menu_guia_conteudo[| i];

        if (!variable_struct_exists(item, "campo"))
            continue;

        if (item.campo != "desenho")
            continue;


        var desenhos = item.valor;


        for (var d = 0; d < array_length(desenhos); d++)
        {
            var desenho = desenhos[d];

            var escala = escala_padrao;

            if (variable_struct_exists(desenho, "scale"))
            {
                escala = desenho.scale;
            }


            var sprites = desenho.sprite;

            // Sprite único
            if (!is_array(sprites))
            {
                sprites = [sprites];
            }


            // =====================================================
            // CALCULA TAMANHO TOTAL
            // =====================================================

            var largura_total = 0;
            var altura_maxima = 0;


            for (var s = 0; s < array_length(sprites); s++)
            {
                var sprite = sprites[s];

                var largura =
                    sprite_get_width(sprite) * escala;

                var altura =
                    sprite_get_height(sprite) * escala;


                largura_total += largura;

                if (altura > altura_maxima)
                {
                    altura_maxima = altura;
                }


                if (s < array_length(sprites) - 1)
                {
                    largura_total += espacamento_sprite;
                }
            }


            // =====================================================
            // POSIÇÃO INICIAL
            // =====================================================

            var x_atual =
                centro_x - (largura_total * 0.5);

            var y_sprite =
                y_conteudo * h;


            // =====================================================
            // DESENHA SPRITES
            // =====================================================

            for (var s = 0; s < array_length(sprites); s++)
            {
                var sprite = sprites[s];

                var largura =
                    sprite_get_width(sprite) * escala;

                var altura =
                    sprite_get_height(sprite) * escala;


                var x_sprite =
                    x_atual + largura * 0.5;

                var y_sprite_real =
                    y_sprite + altura_maxima * 0.5;


                draw_sprite_ext(
                    sprite,
                    0,
                    x_sprite,
                    y_sprite_real,
                    escala,
                    escala,
                    0,
                    c_white,
                    1
                );


                x_atual += largura;


                if (s < array_length(sprites) - 1)
                {
                    x_atual += espacamento_sprite;
                }
            }


            // =====================================================
            // DESCE PARA O TEXTO
            // =====================================================

            y_conteudo += altura_maxima / h;

            y_conteudo += espacamento_desenho;
        }
    }


    // =========================================================
    // 3. CONTEÚDO
    // =========================================================

    for (var i = 0; i < ds_list_size(info_menu_guia_conteudo); i++)
    {
        var item = info_menu_guia_conteudo[| i];


        if (!variable_struct_exists(item, "campo"))
            continue;


        if (item.campo == "desenho")
            continue;


        var valor = item.valor;


        if (!is_array(valor))
            continue;


        // =====================================================
        // VERIFICA SE EXISTEM SPRITES NO CONTEÚDO
        // =====================================================

        var tem_sprite_conteudo = false;

        for (var j = 0; j < array_length(valor); j++)
        {
            if (is_real(valor[j]))
            {
                tem_sprite_conteudo = true;
                break;
            }
        }


        // =====================================================
        // CONTEÚDO COM SPRITES
        // =====================================================

        if (tem_sprite_conteudo)
        {
            // -------------------------------------------------
            // Primeiro identificamos os pares:
            //
            // sprite
            // texto
            //
            // -------------------------------------------------

            var sprite_atual = -1;

            var linhas_gerais = [];


            for (var j = 0; j < array_length(valor); j++)
            {
                var elemento = valor[j];


                // =================================================
                // É SPRITE
                // =================================================

                if (is_real(elemento))
                {
                    sprite_atual = elemento;
                }


                // =================================================
                // É TEXTO
                // =================================================

                else
                {
                    // ---------------------------------------------
                    // Se existe um sprite antes desse texto,
                    // ele forma um bloco sprite + texto
                    // ---------------------------------------------

                    if (sprite_atual != -1)
                    {
                        // Guardamos o par
                        array_push(
                            linhas_gerais,
                            {
                                sprite: sprite_atual,
                                texto: elemento
                            }
                        );

                        sprite_atual = -1;
                    }
                    else
                    {
                        // -----------------------------------------
                        // Texto sem sprite:
                        // é conteúdo geral
                        // -----------------------------------------

                        array_push(
                            linhas_gerais,
                            {
                                sprite: -1,
                                texto: elemento
                            }
                        );
                    }
                }
            }


            // =====================================================
            // SE EXISTIREM DOIS BLOCOS SPRITE + TEXTO,
            // COLOCA LADO A LADO
            // =====================================================

            var blocos = [];

            for (var j = 0; j < array_length(linhas_gerais); j++)
            {
                var bloco = linhas_gerais[j];

                if (bloco.sprite != -1)
                {
                    array_push(blocos, bloco);
                }
            }


            // =====================================================
            // DESENHA OS BLOCOS
            // =====================================================

            if (array_length(blocos) > 0)
            {
                var quantidade = array_length(blocos);

                var largura_coluna =
                    largura_max / quantidade;


                for (var b = 0; b < quantidade; b++)
                {
                    var bloco = blocos[b];

                    var x_coluna =
                        x_conteudo * w
                        + largura_coluna * b
                        + largura_coluna * 0.5;


                    // ---------------------------------------------
                    // Sprite
                    // ---------------------------------------------

                    var escala = 0.1;

                    var largura_sprite =
                        sprite_get_width(bloco.sprite)
                        * escala;

                    var altura_sprite =
                        sprite_get_height(bloco.sprite)
                        * escala;


                    draw_sprite_ext(
                        bloco.sprite,
                        0,
                        x_coluna,
                        y_conteudo * h
                            + altura_sprite * 0.5,
                        escala,
                        escala,
                        0,
                        c_white,
                        1
                    );


                    // ---------------------------------------------
                    // Texto do sprite
                    // ---------------------------------------------

                    var texto_x =
                        x_coluna
                        - string_width(bloco.texto) * 0.5;


                    scr_gerar_fonte(
                        bloco.texto,
                        texto_x,
                        y_conteudo * h
                            + altura_sprite
                            + 0.01 * h,
                        TIPO_FONTE.INFORMACAO,
                        c_black,
                        fa_center
                    );
                }


                // ---------------------------------------------
                // Desce depois da linha
                // ---------------------------------------------

                var maior_altura = 0;

                for (var b = 0; b < array_length(blocos); b++)
                {
                    var altura =
                        sprite_get_height(blocos[b].sprite)
                        * 0.1;

                    if (altura > maior_altura)
                    {
                        maior_altura = altura;
                    }
                }


                y_conteudo +=
                    maior_altura / h;

                y_conteudo += 0.03;


                // ---------------------------------------------
                // Agora desenha os textos gerais
                // ---------------------------------------------

                for (var j = 0; j < array_length(linhas_gerais); j++)
                {
                    var bloco = linhas_gerais[j];

                    if (bloco.sprite == -1)
                    {
                        scr_gerar_fonte(
                            bloco.texto,
                            centro_x,
                            y_conteudo * h,
                            TIPO_FONTE.INFORMACAO,
                            c_black,
                            fa_center
                        );

                        y_conteudo += 0.03;
                    }
                }
            }
        }


        // =====================================================
        // CONTEÚDO NORMAL
        // =====================================================

        else
        {
            for (var j = 0; j < array_length(valor); j++)
            {
                var texto = string(valor[j]);

                draw_set_font(global.fonte);


                var palavras =
                    string_split(texto, " ");

                var linha = "";


                for (var k = 0; k < array_length(palavras); k++)
                {
                    var palavra = palavras[k];

                    var teste =
                        (linha == "")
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
                                x_conteudo * w,
                                y_conteudo * h,
                                TIPO_FONTE.INFORMACAO,
                                c_black,
                                fa_left
                            );

                            y_conteudo += espacamento_linha;
                        }

                        linha = palavra;
                    }
                }


                if (linha != "")
                {
                    scr_gerar_fonte(
                        linha,
                        x_conteudo * w,
                        y_conteudo * h,
                        TIPO_FONTE.INFORMACAO,
                        c_black,
                        fa_left
                    );

                    y_conteudo += espacamento_linha;
                }


                y_conteudo += espacamento_paragrafo;
            }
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
