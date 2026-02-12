//// Limpa a tela com o fundo desejado (pode ser a cor de fundo da sua room)
//draw_set_color(c_black);
//draw_set_alpha(0.5);
//draw_rectangle(0, 0, room_width, room_height, false);  // Fundo preto

//// Desenha o texto digitado
//draw_set_alpha(1);
//draw_set_font(fnt_textos);
//draw_set_color(c_white);

//for (var i = 0; i < array_length(opcoes_menu); i++) {
//    var y_offset = 450 + (i * 40); // Distância entre as opções

//    // Verifica quantas letras já foram digitadas para essa opção
//    var len = string_length(digitado);
//    var palavra = opcoes_menu[i];
    
//    // Desenha a parte digitada em verde
//    if (string_copy(palavra, 1, len) == digitado) {
//        // Desenha a parte digitada em verde
//        draw_text_color(150, y_offset,
//            string_copy(palavra, 1, len), 
//            c_lime, c_lime, c_lime, c_lime, 1
//        );
        
//        // Desenha o restante da palavra em branco
//        draw_text(150 + string_width(string_copy(palavra, 1, len)), y_offset, 
//            string_copy(palavra, len + 1, string_length(palavra))
//        );
//    } else {
//        // Caso contrário, desenha a opção toda em branco
//        draw_text(150, y_offset, palavra);
//    }
//}

//// Se houver um alvo (uma palavra válida), você pode desenhar algo indicando que a palavra foi completada
//if (alvo != noone) {
//    draw_set_color(c_green);
//}

//draw_set_color(c_white);