depth = -100
var w = display_get_gui_width();
var h = display_get_gui_height();


if (global.estado_atual_jogo != ESTADO_JOGO.MENU_CREDITOS)
{
    var digitado_x = w * 0.5;
    var digitado_y = h * 0.90;

    draw_set_halign(fa_center);

    draw_text_transformed(
        digitado_x,
        digitado_y,
        "> " + global.digitado + "_",
        1.5,
        1.5,
        0
    );
}


if (caps_ativo) {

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


//if (global.estado_atual_jogo == ESTADO_JOGO.FASE)
//{
//    var draw_x = 0.06 * w;
//    var draw_y = 0.90 * h;

//    draw_set_halign(fa_left);
//    draw_set_valign(fa_middle);
//    draw_set_color(c_white);

//    var wpm_atual = 0;

//	if (ds_list_size(stats.wpms) > 0)
//	{
//	    wpm_atual =
//	        stats.wpms[| ds_list_size(stats.wpms) - 1];
//	}

//	draw_text(
//	    draw_x,
//	    draw_y - 22,
//	    "WPM: " + string(round(wpm_atual))
//	);
	
//	var soma = 0;
//	var total = ds_list_size(stats.wpms);

//	for (var i = 0; i < total; i++)
//	{
//	    soma += stats.wpms[| i];
//	}

//	var wpm_medio = 0;

//	if (total > 0)
//	{
//	    wpm_medio = soma / total;
//	}

//	draw_text(
//	    draw_x,
//	    draw_y,
//	    "WPM media: " + string(round(wpm_medio))
//	);

//    draw_text(
//        draw_x,
//        draw_y + 22,
//        "Precisao: " + string(round(stats.precisao)) + "%"
//    );

//    draw_text(
//        draw_x,
//        draw_y + 44,
//        "Corretas: " + string(stats.teclas_corretas)
//    );

//    draw_text(
//        draw_x,
//        draw_y + 66,
//        "Erradas: " + string(stats.teclas_erradas)
//    );
//}