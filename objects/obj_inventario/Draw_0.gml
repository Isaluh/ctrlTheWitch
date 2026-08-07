//draw_sprite(slot_sprite, 0, x, y);
draw_self()

// ===============================
if (slot_index < ds_list_size(global.inventario))
{
    var item = global.inventario[| slot_index];

    // Centro do slot = própria posição
    var cx = x;
    var cy = y;

    var spr_w = sprite_get_width(item.sprite);
    var spr_h = sprite_get_height(item.sprite);

    var slot_w = sprite_get_width(sprite_index)  * image_xscale;
    var slot_h = sprite_get_height(sprite_index) * image_yscale;

    var scale = min(slot_w / spr_w, slot_h / spr_h) * 0.5;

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
