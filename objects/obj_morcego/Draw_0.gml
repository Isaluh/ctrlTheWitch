event_inherited();

if (palavra.visivel)
{
    var texto = palavra.texto;
    var draw_x = x;
    var draw_y = y - 40;

    // =============================
    // CONFIG
    // =============================
    var eh_alvo = (global.alvo == id);
    var eh_candidata = (ds_list_find_index(global.palavras_validas, id) != -1);

    var cor_normal = c_white;
    var cor_digitada = c_white;

    if (eh_alvo)
    {
        cor_digitada = c_lime;
    }
    else if (eh_candidata)
    {
        cor_digitada = make_color_rgb(0, 200, 0);
    }

    // =============================
    // PALAVRA ESPAÇADA
    // =============================
    scr_gerar_fonte(
        texto,
        draw_x,
        draw_y,
		TIPO_FONTE.ACAO,
		c_white,
		fa_center,
		texto,
        (eh_alvo || eh_candidata) ? global.digitado : "",
    );

    draw_set_alpha(1);
    draw_set_color(c_white);
}

if(pegou_algo != noone){
	draw_sprite_ext(
        pegou_algo.sprite,
        0,
        x,
        y + 25,
        0.1,
        0.1,
        0,
        c_white,
        1
    );
}