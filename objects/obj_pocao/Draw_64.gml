if (pocao_aberta)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2; 

    draw_sprite_ext(
        spr_fundo_pocao,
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
    // CONFIGURACAO DA POCAO
    // =========================

    var largura = display_get_gui_width();
    var altura = display_get_gui_height();

    var total_itens = ds_list_size(itens_pocao);
    var total_gabarito = ds_list_size(gabarito_pocao);

    var escala = 0.16;

    // Cores
    var cor_verde = make_color_rgb(50, 255, 120);

    // =========================
	// GABARITO
	// =========================

	var item_gab_x = largura * 0.41;
	var item_gab_y = altura * 0.28;
	
	var espacamento_gabarito = 80;
	
	// Dimensões do retângulo
	var margem_x = 25;
	var margem_y = 20;

	var sprite_largura =
	    sprite_get_width(gabarito_pocao[| 0]) * escala;

	var sprite_altura =
	    sprite_get_height(gabarito_pocao[| 0]) * escala;

	// Calcula os limites usando a posição real dos itens
	var inicio_gabarito = item_gab_x;
	var fim_gabarito = item_gab_x + (total_gabarito - 1) * espacamento_gabarito;

	draw_set_color(c_green);
	draw_set_alpha(0.5);

	draw_rectangle(
	    inicio_gabarito - sprite_largura * 0.5 - margem_x,
	    item_gab_y - sprite_altura * 0.5 - margem_y,
	    fim_gabarito + sprite_largura * 0.5 + margem_x,
	    item_gab_y + sprite_altura * 0.5 + margem_y,
	    false
	);

	draw_set_alpha(1);
	draw_set_color(c_white);

	for (var i = 0; i < total_gabarito; i++)
	{
	    var sprite_item = gabarito_pocao[| i];

	    var px = item_gab_x + i * espacamento_gabarito;
	    var py = item_gab_y;

	    draw_sprite_ext(
	        sprite_item,
	        0,
	        px,
	        py,
	        escala,
	        escala,
	        0,
	        c_white,
	        1
	    );

	    // Procura se este item do gabarito já foi confirmado
	    var selecionado = false;

	    for (var j = 0; j < total_itens; j++)
	    {
	        if (itens_pocao_confirmados[j]
	        && itens_pocao[| j] == sprite_item)
	        {
	            selecionado = true;
	            break;
	        }
	    }

	    // Desenha o símbolo de correto sobre o item
	    if (selecionado)
	    {
	        draw_sprite_ext(
	            spr_certo,
	            0,
	            px,
	            py,
	            0.2,
	            0.2,
	            0,
	            c_white,
	            1
	        );
	    }
	}

    // =========================
    // CARROSSEL DE ITENS
    // =========================
	
	var item_car_x = largura * 0.5;
	var item_car_y = altura * 0.48;


    // Espaco entre os tres itens
    var espacamento_carrossel = 130;
    // Escala dos itens
	var escala_carrossel = 0.17;

	// Garante que o índice esteja dentro da lista
	indice_carrossel_pocao = indice_carrossel_pocao mod total_itens;

	// Índices dos itens
	var indice_anterior =
	    (indice_carrossel_pocao - 1 + total_itens) mod total_itens;

	var indice_atual = indice_carrossel_pocao;

	var indice_proximo =
	    (indice_carrossel_pocao + 1) mod total_itens;

	// Posições dos três itens
	var x_anterior = item_car_x - espacamento_carrossel;
	var x_atual    = item_car_x;
	var x_proximo  = item_car_x + espacamento_carrossel;

	var y_anterior = item_car_y;
	var y_atual    = item_car_y;
	var y_proximo  = item_car_y;


	// =========================
	// ITEM ANTERIOR
	// =========================

	var sprite_anterior = itens_pocao[| indice_anterior];

	var alpha_anterior = 0.5;

	if (itens_pocao_confirmados[indice_anterior])
	{
	    alpha_anterior = 0.2;
	}

	draw_sprite_ext(
	    sprite_anterior,
	    0,
	    x_anterior + (sprite_get_xoffset(sprite_anterior) - sprite_get_width(sprite_anterior) * 0.5) * escala_carrossel,
	    y_anterior + (sprite_get_yoffset(sprite_anterior) - sprite_get_height(sprite_anterior) * 0.5) * escala_carrossel,
	    escala_carrossel,
	    escala_carrossel,
	    0,
	    c_white,
	    alpha_anterior
	);


	// =========================
	// ITEM ATUAL (CENTRO)
	// =========================

	var sprite_atual = itens_pocao[| indice_atual];

	var alpha_atual = 1;

	if (itens_pocao_confirmados[indice_atual])
	{
	    alpha_atual = 0.2;
	}

	draw_sprite_ext(
	    sprite_atual,
	    0,
	    x_atual + (sprite_get_xoffset(sprite_atual) - sprite_get_width(sprite_atual) * 0.5) * escala_carrossel,
	    y_atual + (sprite_get_yoffset(sprite_atual) - sprite_get_height(sprite_atual) * 0.5) * escala_carrossel,
	    escala_carrossel,
	    escala_carrossel,
	    0,
	    c_white,
	    alpha_atual
	);


	// =========================
	// PRÓXIMO ITEM
	// =========================

	var sprite_proximo = itens_pocao[| indice_proximo];

	var alpha_proximo = 0.5;

	if (itens_pocao_confirmados[indice_proximo])
	{
	    alpha_proximo = 0.2;
	}

	draw_sprite_ext(
	    sprite_proximo,
	    0,
	    x_proximo + (sprite_get_xoffset(sprite_proximo) - sprite_get_width(sprite_proximo) * 0.5) * escala_carrossel,
	    y_proximo + (sprite_get_yoffset(sprite_proximo) - sprite_get_height(sprite_proximo) * 0.5) * escala_carrossel,
	    escala_carrossel,
	    escala_carrossel,
	    0,
	    c_white,
	    alpha_proximo
	);

    // =========================
    // SETAS E ENTER
    // =========================

    for (var i = 0; i < ds_list_size(global.info_minigame); i++)
    {
        var info = global.info_minigame[| i];

        if (info.desenho != -1)
        {
            draw_sprite_ext(
                info.desenho,
                0,
                largura * info.x,
                altura * info.y,
                info.desenho == spr_enter ? 0.08 : 0.07,
                info.desenho == spr_enter ? 0.08 : 0.07,
                0,
                c_white,
                1
            );
        }
    }
	
	// =========================
	// BARRA DE TEMPO
	// =========================

	// Mesma largura da UI do amuleto
	var barra_largura = sprite_get_width(spr_fundo_pocao) * 0.48;
	var barra_altura = 18;

	var perc = clamp(
	    tempo.correndo / tempo.max,
	    0,
	    1
	);

	// Centralizada horizontalmente
	var bx_barra = cx - barra_largura * 0.5;

	// Coloca a barra no pé da sprite
	var altura_sprite = sprite_get_height(spr_fundo_pocao);
	var by_barra = cy - barra_altura * 0.5 + 340;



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
