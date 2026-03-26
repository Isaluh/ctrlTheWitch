if (!item_data.visivel) exit;

draw_self();

if(!item_data.palavra.visivel) exit;
var y_txt = y + offset_y;
var txt_x = x - string_width(palavra_final) / 2;


// PALAVRA BLOQUEADA
if (item_data.palavra.bloqueada)
{
    draw_set_alpha(0.8);
    draw_set_color(c_white);

    draw_text(txt_x, y_txt, palavra_final);

    draw_set_alpha(1);
    draw_set_color(c_white);

    exit;
}

// PALAVRA ATIVA
if (global.alvo == id)
{
    var len = string_length(global.digitado);

    draw_text_color(
        txt_x, y_txt,
        string_copy(palavra_final, 1, len),
        c_lime, c_lime, c_lime, c_lime, 1
    );

    draw_text(
        txt_x + string_width(string_copy(palavra_final, 1, len)),
        y_txt,
        string_copy(palavra_final, len + 1, string_length(palavra_final))
    );

    exit;
}

// PALAVRAS CANDIDATAS
if (ds_list_find_index(global.palavras_validas, id) != -1)
{
    var len = string_length(global.digitado);

    draw_text_color(
        txt_x, y_txt,
        string_copy(palavra_final, 1, len),
        make_color_rgb(0, 200, 0),
        make_color_rgb(0, 200, 0),
        make_color_rgb(0, 200, 0),
        make_color_rgb(0, 200, 0),
        1
    );

    draw_text(
        txt_x + string_width(string_copy(palavra_final, 1, len)),
        y_txt,
        string_copy(palavra_final, len + 1, string_length(palavra_final))
    );

    exit;
}


// NORMAL
draw_text(txt_x, y_txt, palavra_final);


//VER AREA APROX
//draw_set_color(c_purple);
//draw_set_alpha(0.4);
//draw_circle(item_x, item_y, area_aprox, false);

draw_set_alpha(1);