draw_self();
draw_set_font(fnt_textos);

// posição do texto
var x_text = x;
var y_text = y + offset_y;

// parte digitada
//if (ativo && indice_char > 0)
//{
//    draw_set_color(c_lime);
//    draw_text(x_text, y_text, string_copy(palavra_final, 1, indice_char));
//}

// parte restante
draw_set_color(c_white); 
draw_text( 
	x_text + string_width(string_copy(palavra_final, 1, indice_char)), 
	y_text, 
	string_copy( palavra_final, indice_char + 1, string_length(palavra_final) 
	) 
);

// reset de cor (boa prática)
draw_set_color(c_white);