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

//((ativo && indice_char > 0) || ds_list_size(palavras_validas))
if(ativo && indice_char > 0){
	show_debug_message(palavra_ativa)
	show_debug_message(indice_char)
	draw_set_color(c_lime);
    draw_text(x_text, y_text, string_copy(palavra_final, 1, indice_char));
}

// parte restante
draw_set_color(c_white); 
draw_text( 
	x_text + string_width(string_copy(palavra_final, 1, indice_char)), 
	y_text, 
	string_copy(palavra_final, indice_char + 1, string_length(palavra_final) 
	) 
);

// reset de cor (boa prática)
//draw_set_color(c_white);

//draw_self();
//draw_set_font(fnt_textos);

//var x_text = x;
//var y_text = y + offset_y;

//var prefixo_len = string_length(global.digitado);

//// ===== PREFIXO (ambiguidade) =====
//if (!ativo && prefixo_len > 0 && string_starts_with(palavra_final, global.digitado))
//{
//    draw_set_color(c_lime);
//    draw_text(
//        x_text,
//        y_text,
//        string_copy(palavra_final, 1, prefixo_len)
//    );
//}

//// ===== PALAVRA ATIVA =====
//else if (ativo && indice_char > 0)
//{
//    draw_set_color(c_lime);
//    draw_text(
//        x_text,
//        y_text,
//        string_copy(palavra_final, 1, indice_char)
//    );
//}

//// ===== RESTANTE =====
//var pintado = ativo ? indice_char : prefixo_len;

//draw_set_color(c_white);
//draw_text(
//    x_text + string_width(string_copy(palavra_final, 1, pintado)),
//    y_text,
//    string_copy(palavra_final, pintado + 1, string_length(palavra_final))
//);

//draw_set_color(c_white);
