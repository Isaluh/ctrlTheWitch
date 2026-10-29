event_inherited();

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

if (possivel_pegar) {
    var _aviso_x = x + sprite_width / 2 - 8;
    var _aviso_y = y + sprite_height / 2 - 12;
	
    draw_sprite_ext(spr_aviso, 0, _aviso_x, _aviso_y, 0.06, 0.06, 0, c_white, 1);
}