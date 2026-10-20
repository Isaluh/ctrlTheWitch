
var w = display_get_gui_width();
var h = display_get_gui_height();

var indice_letra = 0;

for (var i = 0; i < ds_list_size(info_introducao); i++)
{
    var item = info_introducao[| i];

    if (variable_struct_exists(item, "desenho"))
    {
        if (item.desenho == "spr_logo")
        {
            draw_sprite_ext(
                spr_logo,
                0,
                item.x * w,
                item.y * h,
                0.2,
                0.2,
                0,
                c_white,
                1
            );
        }
    }

    else if (variable_struct_exists(item, "texto"))
    {
        var texto = item.texto;
        var total = string_length(texto);

        var letras_visiveis = clamp(
            floor(tempo_intro / intervalo_letra)
                - indice_letra + 1,
            0,
            total
        );

        scr_gerar_fonte_typing(
            texto,
            item.x * w,
            item.y * h,
            item.variacao,
            c_white,
            item.align,
            letras_visiveis
        );

        indice_letra += total;
    }
}

draw_set_alpha(1);

var alpha_enter = 0.625 + sin(current_time / 800) * 0.375;

draw_sprite_ext(
    spr_enter,
    0,
    w * 0.93,
    h * 0.90,
    0.08,
    0.08,
    0,
    c_white,
    alpha_enter
);

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
