// escolhe sprite do slot
if (slot_index == global.slot_selecionado)
{
	draw_sprite(spr_slot, 0, x, y);
	//draw_sprite(spr_slot_selecionado, 0, x, y);
}
else
{
	draw_sprite(spr_slot, 0, x, y);
}

// ===============================
// DESENHA ITEM NO SLOT
// ===============================
if (slot_index < ds_list_size(global.inventario))
{
    var item = global.inventario[| slot_index];

    var cx = x + sprite_width  / 2;
    var cy = y + sprite_height / 2;

    //draw_sprite(item.sprite, 0, cx, cy);
	var spr_w = sprite_get_width(item.sprite);
	var spr_h = sprite_get_height(item.sprite);

	var scale_x = sprite_width  / spr_w;
	var scale_y = sprite_height / spr_h;

	var scale = min(scale_x, scale_y) * 0.8; // 0.8 = margem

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
