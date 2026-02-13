// Fundo escuro
draw_set_color(c_black);
draw_set_alpha(0.5);
draw_rectangle(0, 0, room_width, room_height, false);

draw_set_alpha(1);
draw_set_font(fnt_textos);

var total = array_length(opcoes_menu);

for (var i = 0; i < total; i++)
{
    var texto_visual = opcoes_menu[i];
    var texto_digitavel = ds_list_find_value(opcoes_escrita, i);
    
    var y_offset = 450 + (i * 40);
    var len = string_length(global.digitado);

    // Se o digitado combina com o início da palavra digitável
    if (string_copy(texto_digitavel, 1, len) == global.digitado)
    {
        // Parte verde (baseada no digitável)
        var parte_verde = string_copy(texto_visual, 1, len);

        draw_text_color(
            150,
            y_offset,
            parte_verde,
            c_lime, c_lime, c_lime, c_lime,
            1
        );

        // Resto branco
        draw_set_color(c_white);
        draw_text(
            150 + string_width(parte_verde),
            y_offset,
            string_copy(texto_visual, len + 1, string_length(texto_visual))
        );
    }
    else
    {
        draw_set_color(c_white);
        draw_text(150, y_offset, texto_visual);
    }
}
