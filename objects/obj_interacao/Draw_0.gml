if (!item_data.visivel) exit;
draw_self();

var y_txt = y + offset_y;
var txt_x = x - string_width(palavra_final) / 2;
var ctrl = obj_digitacao_controller;

// PALAVRA ATIVA
if (ctrl.alvo == id)
{
    var len = string_length(ctrl.digitado);

    // desenha parte digitada em verde mais forte
    draw_text_color(
        txt_x, y_txt,
        string_copy(palavra_final, 1, len),
        c_lime, c_lime, c_lime, c_lime, 1
    );

    // desenha restante da palavra normalmente
    draw_text(
        txt_x + string_width(string_copy(palavra_final, 1, len)),
        y_txt,
        string_copy(palavra_final, len + 1, string_length(palavra_final))
    );

    exit;
}

// PALAVRAS CANDIDATAS (ainda não travadas)
if (ds_list_find_index(ctrl.palavras_validas, id) != -1)
{
    var len = string_length(ctrl.digitado);

    // desenha parte digitada em verde mais suave
    draw_text_color(
        txt_x, y_txt,
        string_copy(palavra_final, 1, len),
        make_color_rgb(0, 200, 0),  // verde mais claro
        make_color_rgb(0, 200, 0),
        make_color_rgb(0, 200, 0),
        make_color_rgb(0, 200, 0),
        1
    );

    // desenha restante da palavra normalmente
    draw_text(
        txt_x + string_width(string_copy(palavra_final, 1, len)),
        y_txt,
        string_copy(palavra_final, len + 1, string_length(palavra_final))
    );

    exit;
}

// PALAVRAS NORMAIS (não candidatas)
draw_text(txt_x, y_txt, palavra_final);

//VER AREA APROX
//draw_set_color(c_purple);
//draw_set_alpha(0.4);
//draw_circle(item_x, item_y, area_aprox, false);

//draw_set_alpha(1);