event_inherited();

if (saco_aberto)
{
	
	var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;
	depth = -10
	draw_sprite_ext(
        spr_quadro,
        10,
        cx,
        cy,
        0.45,
        0.45,
        0,
        c_white,
        1
    );
	
    //// =========================
    //// CONFIGURAÇÃO
    //// =========================

    var total_slots = global.slots;
	//var total_slots = 12;
	var por_linha = 6;
    var slot_tamanho = sprite_get_width(spr_inventario) * 0.5;
    var espacamento = slot_tamanho + 8;

    var linhas = ceil(total_slots / por_linha);

    var largura = min(total_slots, por_linha) * espacamento;
    var altura = linhas * espacamento + 100;


    //// =========================
    //// POSIÇÃO DOS SLOTS
    //// =========================

    var inicio_x = cx - largura / 2 + espacamento / 2;
    var inicio_y = cy - altura / 2 + espacamento;

    for (var i = 0; i < total_slots; i++)
    {
        var coluna = i mod por_linha;
        var linha = i div por_linha;

        var x_slot = inicio_x + coluna * espacamento;
        var y_slot = inicio_y + linha * espacamento;

    //    // =========================
    //    // SLOT
    //    // =========================

        draw_sprite_ext(
            spr_inventario,
            0,
            x_slot + 5,
            y_slot + 5,
            0.5,
            0.5,
            0,
            c_white,
            1
        );

        // =========================
        // ITEM, SE EXISTIR
        // =========================

        if (i < ds_list_size(global.inventario))
        {
            var item = global.inventario[| i];

            var spr_w = sprite_get_width(item.sprite);
            var spr_h = sprite_get_height(item.sprite);

            var slot_w = sprite_get_width(spr_inventario) * 0.5;
            var slot_h = sprite_get_height(spr_inventario) * 0.5;

            var escala = min(slot_w / spr_w, slot_h / spr_h) * 0.5;

            draw_sprite_ext(
                item.sprite,
                0,
                x_slot + 5,
                y_slot + 5,
                escala,
                escala,
                0,
                c_white,
                1
            );
        }

        // =========================
        // NÚMERO
        // =========================

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        scr_gerar_fonte(
            string(i + 1),
            x_slot + 7,
            y_slot + 40,
            TIPO_FONTE.ACAO,
            keyboard_check_pressed(ord(i + 1))
	        ? make_color_rgb(133,95,226)
	        : c_white
        );
		
		var selecionado = slot_selecionado(i);

		if (selecionado)
		{
		    draw_sprite_ext(
		        spr_inventario,
		        0,
		        x_slot + 5,
		        y_slot + 5,
		        0.5,
		        0.5,
		        0,
		        make_color_rgb(133,95,226),
		        1
		    );
		}
		else
		{
		    draw_sprite_ext(
		        spr_inventario,
		        0,
		        x_slot + 5,
		        y_slot + 5,
		        0.5,
		        0.5,
		        0,
		        c_white,
		        1
		    );
		}
    }

    // =========================
    // SAIR / CONTINUAR
    // =========================

    scr_gerar_fonte(
        "Sair",
        cx + 68,
        cy + 184,
        TIPO_FONTE.ACAO,
		c_white,
		fa_center,
		"Sair",
        global.digitado
    );

    scr_gerar_fonte(
        "Empacotar",
        cx + 218,
        cy + 184,
        TIPO_FONTE.ACAO,
        c_white,
		fa_center,
		"Empacotar",
        global.digitado
    );
}
