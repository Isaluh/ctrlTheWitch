draw_self();

if (sorteio > 0 && tempo_gorjeta > 0)
{
    var progresso = 1 - (tempo_gorjeta / 30);

    // Movimento para cima
    var _altura = 100 + (progresso * 40);

    // Começa visível e desaparece no final
    var _alpha = 1 - power(progresso, 2);

    draw_set_alpha(_alpha);
    draw_set_color(c_lime);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_text(
        x + 55,
        y - _altura,
        "+" + string(sorteio)
    );
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//var y_depth = y;

//draw_set_color(c_yellow);
//draw_circle(x, y, 4, false);

//draw_set_color(c_red);
//draw_circle(x, y_depth, 5, false);

//draw_set_color(c_lime);
//draw_line(x, y, x, y_depth);

//draw_set_color(c_white);
//draw_text(x + 8, y_depth, "depth=" + string(y_depth)
//);

//draw_set_color(c_red);
//draw_set_alpha(0.3);
//draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
//draw_set_alpha(1);

////VER AREA APROX
//draw_set_color(c_olive);
//draw_set_alpha(0.4);
//draw_circle(x, y, area_aprox, false);
//draw_set_alpha(1);

//if (global.debug_path_livre)
//    draw_set_color(c_lime);
//else
//    draw_set_color(c_red);

//draw_set_alpha(0.7);

//draw_line(
//    global.debug_path_start_x,
//    global.debug_path_start_y,
//    global.debug_path_end_x,
//    global.debug_path_end_y
//);

//draw_set_alpha(1);
//draw_set_color(c_white);


//if (seguindo && path_exists(caminho))
//{
//    draw_set_color(c_lime);

//    var n = path_get_number(caminho);

//    for (var i = 0; i < n - 1; i++)
//    {
//        var x1 = path_get_point_x(caminho, i);
//        var y1 = path_get_point_y(caminho, i);
//        var x2 = path_get_point_x(caminho, i + 1);
//        var y2 = path_get_point_y(caminho, i + 1);

//        draw_line(x1, y1, x2, y2);
//        draw_circle(x1, y1, 3, false);
//    }

//    draw_set_alpha(0.2)
//    draw_set_color(c_lime);
//    draw_circle(x, y, area_aprox, false);
//	draw_set_alpha(1)

    //if (instance_exists(alvo))
    //{
    //    draw_set_color(c_blue);
    //    draw_circle(alvo.area_x, alvo.area_y, alvo.area_aprox, false);
    //}

    //draw_set_alpha(1);
//}