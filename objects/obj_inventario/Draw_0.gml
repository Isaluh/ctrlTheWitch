//draw_sprite(slot_sprite, 0, x, y);
draw_self()

if (slot_index < ds_list_size(global.inventario))
{
    var item = global.inventario[| slot_index];

    // Centro do slot
    var cx = x;
    var cy = y;

    // Tamanho do slot
    var slot_w =
        sprite_get_width(sprite_index) * image_xscale;
    var slot_h =
        sprite_get_height(sprite_index) * image_yscale;

    //SACO
    if (item.object_index == obj_saco)
    {
        var saco_spr = item.sprite;
        var saco_w =
            sprite_get_width(saco_spr);
        var saco_h =
            sprite_get_height(saco_spr);
        var saco_scale =
            min(slot_w / saco_w, slot_h / saco_h) * 0.5;

        // DESENHAR SACO
        draw_sprite_ext(
            saco_spr,
            0,
            cx,
            cy,
            saco_scale,
            saco_scale,
            0,
            c_white,
            1
        );

        // ITENS DENTRO DO SACO
        var itens = item.itens_no_saco;

        var qtd_itens = array_length(itens);

        if (qtd_itens > 0)
        {
            var item_scale = saco_scale * 0.9;
            var espacamento = 1;

            //CALCULAR ALTURA TOTAL DA COLUNA
            var altura_total = 0;

            for (var i = 0; i < qtd_itens; i++)
            {
                var item_spr = itens[i].sprite;
                var item_h =
                    sprite_get_height(item_spr) * item_scale;
                altura_total += item_h;
				
                if (i > 0)
                    altura_total += espacamento;
            }

            //POSIÇÃO INICIAL
            var pos_y =
                cy - altura_total * 0.5;

            //DESENHAR ITENS
            for (var i = 0; i < qtd_itens; i++)
            {
                var item_spr = itens[i].sprite;
                var item_h =
                    sprite_get_height(item_spr) * item_scale;

                draw_sprite_ext(
                    item_spr,
                    0,
                    cx,
                    pos_y + item_h * 0.5,
                    item_scale,
                    item_scale,
                    0,
                    c_white,
                    0.85
                );

                pos_y +=
                    item_h +
                    espacamento;
            }
        }
    }

    //ITEM NORMAL
    else
    {
        var spr_w =
            sprite_get_width(item.sprite);

        var spr_h =
            sprite_get_height(item.sprite);

        var scale =
            min(slot_w / spr_w, slot_h / spr_h) * 0.5;

        draw_sprite_ext(
            item.sprite,
            0,
            cx,
            cy,
            scale,
            scale,
            0,
            c_white,
            1
        );
    }
}

if (keyboard_check(vk_tab))
{
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    var numero = string(slot_index + 1);
	
	scr_gerar_fonte(
	    numero,
	    x,
	    y + 28,
	    TIPO_FONTE.ACAO,
	    keyboard_check_pressed(ord(numero))
	        ? make_color_rgb(133,95,226)
	        : c_white
	);

}
