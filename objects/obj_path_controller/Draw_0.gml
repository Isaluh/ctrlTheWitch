//if (seguindo && path_exists(caminho) && instance_exists(quem_esta_andando))
//{
//    // Desenha a linha do caminho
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

//    // Desenha o raio de aproximação de QUEM ESTÁ ANDANDO (Verde)
//    draw_set_alpha(0.2);
//    draw_set_color(c_lime);
//    draw_circle(quem_esta_andando.x, quem_esta_andando.y, quem_esta_andando.area_aprox, false);

//    // Desenha o raio de aproximação do ALVO (Azul)
//    if (instance_exists(alvo))
//    {
//        draw_set_color(c_blue);
//        draw_circle(alvo.area_x, alvo.area_y, alvo.area_aprox, false);
//    }
//    draw_set_alpha(1);
//}

draw_set_alpha(0.3); 
draw_set_color(c_red); 
mp_grid_draw(grid); 
draw_set_alpha(1);