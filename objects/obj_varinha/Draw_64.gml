if (varinha_aberto)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2; 

    draw_sprite_ext(
        spr_fundo_varinha,
        10,
        cx,
        cy,
        0.6,
        0.6,
        0,
        c_white,
        1
    );

    var largura = display_get_gui_width();
    var altura = display_get_gui_height();

	var itens = dados[0];
	var gabarito = dados[1];
	
    // ITENS DA VARINHA
    var total_itens = ds_list_size(global.info_minigame);

	for (var i = 0; i < total_itens; i++)
	{
	    var info = global.info_minigame[| i];

	    var pos_x = largura * info.x;
	    var pos_y = altura * info.y;

	    // ==========================================
	    // VERIFICA SE JÁ FOI SELECIONADO
	    // ==========================================

	    var bloqueada = false;

	    for (var j = 0; j < array_length(selecionados); j++)
	    {
	        if (selecionados[j] == info.acao)
	        {
	            bloqueada = true;
	            break;
	        }
	    }


	    // ==========================================
	    // SPRITE
	    // ==========================================

	    var sprite = info.desenho;

	    var escala_sprite = 0.1;

	    var sprite_largura = sprite_get_width(sprite) * escala_sprite;
	    var sprite_altura = sprite_get_height(sprite) * escala_sprite;


	    // ==========================================
	    // É GABARITO?
	    // ==========================================

	    var eh_gabarito = false;

	    for (var j = 0; j < ds_list_size(gabarito); j++)
	    {
	        var item_gabarito = gabarito[| j];

	        if (info.desenho == item_gabarito.sprite)
	        {
	            eh_gabarito = true;
	            break;
	        }
	    }


	    // ==========================================
	    // QUADRADO DO GABARITO
	    // ==========================================

	    if (eh_gabarito)
	    {
	        draw_set_color(c_green);
	        draw_set_alpha(0.5);

	        draw_rectangle(
	            pos_x - sprite_largura * 0.65,
	            pos_y - sprite_altura * 0.65,
	            pos_x + sprite_largura * 0.65,
	            pos_y + sprite_altura * 0.65,
	            false
	        );

	        draw_set_alpha(1);
	        draw_set_color(c_white);
	    }


	    // ==========================================
	    // DESENHA SPRITE
	    // ==========================================

	    draw_sprite_ext(
	        sprite,
	        0,
	        pos_x,
	        pos_y,
	        escala_sprite,
	        escala_sprite,
	        0,
	        c_white,
	        1
	    );


	    // ==========================================
	    // DESENHA TEXTO
	    // ==========================================

	    scr_gerar_fonte(
	        info.texto,
	        pos_x,
	        pos_y + sprite_altura * 0.75,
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
	var barra_largura = sprite_get_width(spr_fundo_amuleto) * 0.5;
	var barra_altura = 16;

	var perc = clamp(
	    tempo.correndo / tempo.max,
	    0,
	    1
	);

	// Centralizada horizontalmente
	var bx_barra = cx - barra_largura * 0.5;

	// Coloca a barra no pé da sprite
	var altura_sprite = sprite_get_height(spr_fundo_amuleto);
	var by_barra = cy - barra_altura * 0.5 + 267;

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
