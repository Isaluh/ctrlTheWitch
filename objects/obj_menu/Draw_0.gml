// Fundo escuro
draw_set_color(c_black);
draw_set_alpha(0.5);
draw_rectangle(0, 0, room_width, room_height, false);

draw_set_alpha(1);
draw_set_font(fnt_witch);

var total = array_length(opcoes_menu);

for (var i = 0; i < total; i++)
{
    var texto_visual = opcoes_menu[i];
    var texto_digitavel = ds_list_find_value(opcoes_escrita, i);

    var y_offset = 450 + (i * 40);
    var len = string_length(global.digitado);

    var x_base = 150;

    // ===============================
    // CASO: está correto parcialmente
    // ===============================
    if (string_copy(texto_digitavel, 1, len) == global.digitado)
    {
        // PARTE VERDE
        var parte_verde = string_copy(texto_visual, 1, len);

        scr_palavra_espacada(parte_verde, x_base, y_offset, -1, c_lime);

        // calcula posição final da parte verde
        var x_continua = x_base + string_width(parte_verde) + (len * 2);

        // PARTE BRANCA
        scr_palavra_espacada(
            string_copy(texto_visual, len + 1, string_length(texto_visual)),
            x_continua,
            y_offset,
            2
        );
    }
    else
    {
        // TEXTO NORMAL
        scr_palavra_espacada(texto_visual, x_base, y_offset, 2);
    }
}