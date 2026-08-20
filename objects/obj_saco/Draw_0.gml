event_inherited();

if (saco_aberto)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;

    depth = -10;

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

    // =========================
    // CONFIGURAÇÃO
    // =========================

    var total_slots = global.slots;
    var por_linha = 6;

    var slot_tamanho = sprite_get_width(spr_inventario) * 0.5;
    var espacamento = slot_tamanho + 8;

    var linhas = ceil(total_slots / por_linha);

    var largura = min(total_slots, por_linha) * espacamento;
    var altura = linhas * espacamento + 100;


    // =========================
    // POSIÇÃO DOS SLOTS
    // =========================

    var inicio_x = cx - largura / 2 + espacamento / 2;
    var inicio_y = cy - altura / 2 + espacamento;


    // =========================
    // SLOTS
    // =========================

    for (var i = 0; i < total_slots; i++)
    {
		var numero_slot = i + 1;
		
        var coluna = i mod por_linha;
        var linha = i div por_linha;

        var x_slot = inicio_x + coluna * espacamento;
        var y_slot = inicio_y + linha * espacamento;

        var selecionado = false;

		for (var s = 0; s < array_length(itens_selecionados); s++)
		{
		    if (itens_selecionados[s] == numero_slot)
		    {
		        selecionado = true;
		        break;
		    }
		}


        // =========================
        // SLOT
        // =========================

        draw_sprite_ext(
            spr_inventario,
            0,
            x_slot + 5,
            y_slot + 5,
            0.5,
            0.5,
            0,
            selecionado
                ? make_color_rgb(150,116,237)
                : c_white,
            1
        );


        // =========================
        // ITEM
        // =========================

        if (i < ds_list_size(global.inventario))
        {
            var item = global.inventario[| i];

            var spr_w = sprite_get_width(item.sprite);
            var spr_h = sprite_get_height(item.sprite);

            var slot_w = sprite_get_width(spr_inventario) * 0.5;
            var slot_h = sprite_get_height(spr_inventario) * 0.5;

            var escala = min(
                slot_w / spr_w,
                slot_h / spr_h
            ) * 0.5;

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
        // NÚMERO DO SLOT
        // =========================

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        // Procura a ação correspondente
        // a este slot dentro da lista
        if (i < ds_list_size(global.info_minigame) - 2)
        {
            var info = global.info_minigame[| i];

            scr_gerar_fonte(
                info.texto,
                x_slot + 7,
                y_slot + 40,
                info.variacao,
                keyboard_check_pressed(ord(string(numero_slot)))
                    ? make_color_rgb(133,95,226)
                    : c_white,
				fa_center,
				info.texto,
				global.digitado,
				variable_struct_exists(info, "bloqueada") ? info.bloqueada : false
            );
			// || global.inventario[| i].sprite == obj_saco (tem q bloquear se for saco)
        }
    }


    // =========================
    // AÇÕES FIXAS
    // =========================

    var total_acoes = ds_list_size(global.info_minigame);

    for (var i = 0; i < total_acoes; i++)
    {
        var info = global.info_minigame[| i];

        // Os primeiros itens são os slots.
        // Aqui desenhamos apenas as ações
        // que possuem posição definida.
        if (info.x != 0 && info.y != 0)
        {
            scr_gerar_fonte(
                info.texto,
                display_get_gui_width() * info.x,
                display_get_gui_height() * info.y,
                info.variacao,
                c_white,
                fa_center,
                info.acao,
                global.digitado,
				info.texto == "Empacotar" && array_length(itens_selecionados) == 0
            );
        }
    }
}

if (em_tempo)
{
    var barra_largura = 60;
    var barra_altura = 8;

    var perc = clamp(
        tempo.correndo / tempo.max,
        0,
        1
    );

    var bx_barra = x - barra_largura * 0.5;
    var by_barra = y - 70;

    // Fundo
    draw_set_color(c_black);

    draw_rectangle(
        bx_barra - 1,
        by_barra - 1,
        bx_barra + barra_largura + 1,
        by_barra + barra_altura + 1,
        false
    );

    // Preenchimento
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