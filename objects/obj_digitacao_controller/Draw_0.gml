if (caps_ativo) {
	var w = display_get_gui_width();
	var h = display_get_gui_height();

    var draw_x = 0.06 * w;
	var draw_y = 0.9 * h;

    draw_sprite_ext(
        spr_capslock, 
        0,
        draw_x,
        draw_y,
        0.1, 0.1,
        0,
        c_white,
        1
    );
}