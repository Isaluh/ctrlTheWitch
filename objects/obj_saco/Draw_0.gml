event_inherited();

if (saco_aberto)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;

    depth = -300;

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
	
	depth = 0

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


	    // =========================
	    // ITEM DO INVENTÁRIO
	    // =========================

	    var tem_item = i < ds_list_size(global.inventario);
	    var item = undefined;

	    if (tem_item)
	    {
	        item = global.inventario[| i];
	    }


	    // =========================
	    // É SACO?
	    // =========================

	    var eh_saco = false;

	    if (tem_item)
	    {
	        eh_saco = (
	            item.variante == TIPO_EXTRA_ITEM.SACO
	        );
	    }


	    // =========================
	    // ESTÁ SELECIONADO?
	    // =========================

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
	    // LIMITE DE ITENS
	    // =========================

	    var limite_itens =
	        (global.fase_atual >= 4) ? 3 : 2;

	    var limite_atingido =
	        array_length(itens_selecionados) >= limite_itens;


	    // =========================
	    // BLOQUEIOS
	    // =========================

	    // Se chegou no limite, bloqueia os
	    // que não estão selecionados.
	    var bloqueado_por_limite =
	        limite_atingido && !selecionado;


	    // Saco nunca pode ser colocado
	    // dentro de outro saco.
	    var bloqueado_por_saco =
	        eh_saco;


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

	    if (tem_item)
	    {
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

	    if (i < ds_list_size(global.info_minigame) - 2)
	    {
	        var info = global.info_minigame[| i];

	        var bloqueada =
	            (
	                variable_struct_exists(info, "bloqueada")
	                && info.bloqueada
	            )
	            || bloqueado_por_limite
	            || bloqueado_por_saco;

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
	            bloqueada
	        );
	    }
	}

    // =========================
    // AÇÕES FIXAS
    // =========================

    var total_acoes = ds_list_size(global.info_minigame);

    for (var i = 0; i < total_acoes; i++)
    {
        var info = global.info_minigame[| i];


        if (info.x != 0 && info.y != 0)
        {
            scr_gerar_fonte(
                info.texto,
                display_get_gui_width() * info.x,
                display_get_gui_height() * info.y,
                info.variacao,
                c_white,
                fa_center,
                variable_struct_exists(info, "acao") ? info.acao : "",
                global.digitado,
				info.texto == "Empacotar" && array_length(itens_selecionados) == 0
            );
        }
    }
}

