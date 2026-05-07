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

if (global.estado_atual_jogo == ESTADO_JOGO.FASE)
{
    var w = display_get_gui_width();
    var h = display_get_gui_height();

    var draw_x = 0.06 * w;
    var draw_y = 0.90 * h;

    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);

    draw_text(
        draw_x,
        draw_y,
        "WPM: " + string(round(stats.wpm))
    );

    draw_text(
        draw_x,
        draw_y + 22,
        "Precisao: " + string(round(stats.precisao)) + "%"
    );

    draw_text(
        draw_x,
        draw_y + 44,
        "Corretas: " + string(stats.teclas_corretas)
    );

    draw_text(
        draw_x,
        draw_y + 66,
        "Erradas: " + string(stats.teclas_erradas)
    );
}