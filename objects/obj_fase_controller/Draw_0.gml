var estado = global.estado_atual_jogo;

// ===== VELA DE TEMPO =====
if (estado != ESTADO_JOGO.FASE && estado != ESTADO_JOGO.MINIGAME) exit;


// ==============================
// TEMPO
// ==============================

var tempo_total = global.fases[global.fase_atual].tempo;
var tempo_passado = global.estado_fase.tempo_correndo;
var tempo_restante = max(0, tempo_total - tempo_passado);

var texto_tempo = scr_tempo_formatado(tempo_restante);

var proporcao = 1;

if (tempo_total > 0)
{
    proporcao = clamp(
        (tempo_total - tempo_passado) / tempo_total,
        0,
        1
    );
}


// ==============================
// POSIÇÃO / ESCALA
// ==============================

var vela_x = -22;
var vela_y = 220;

var escala = 0.22;


// Tamanho original da sprite
var sprite_w = sprite_get_width(spr_vela_tempo);
var sprite_h = sprite_get_height(spr_vela_tempo);


// ==============================
// PARTES DA VELA
// ==============================

// Ajuste esses valores para sua sprite
var top_h = 400;
var bottom_h = 210;

var meio_h = sprite_h - top_h - bottom_h;


// ==============================
// ALTURAS VISUAIS
// ==============================

var top_tela = top_h * escala;
var bottom_tela = bottom_h * escala;
var meio_tela = meio_h * escala;


// Quanto do meio ainda existe
var meio_atual = meio_tela * proporcao;


// ==============================
// TOP
// ==============================

// O TOP DESCE conforme o tempo passa
var top_y = vela_y + (meio_tela - meio_atual);


draw_sprite_part_ext(
    spr_vela_tempo,
    0,

    0,
    0,
    sprite_w,
    top_h,

    vela_x,
    top_y,

    escala,
    escala,

    c_white,
    1
);


// ==============================
// MEIO
// ==============================

if (meio_atual > 0)
{
    var meio_source_h = meio_h * proporcao;

    draw_sprite_part_ext(
        spr_vela_tempo,
        0,

        0,
        top_h,
        sprite_w,
        meio_source_h,

        vela_x,
        top_y + top_tela,

        escala,
        escala,

        c_white,
        1
    );
}


// ==============================
// BOTTOM
// ==============================

// O BOTTOM NÃO SE MOVE

draw_sprite_part_ext(
    spr_vela_tempo,
    0,

    0,
    top_h + meio_h,
    sprite_w,
    bottom_h,

    vela_x,
    vela_y + top_tela + meio_tela,

    escala,
    escala,

    c_white,
    1
);


// ==============================
// TEXTO
// ==============================

draw_set_font(fnt_primaria);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_text(
    (vela_x + (sprite_w * escala) * 0.5) - 6,
    vela_y + (sprite_h * escala) - 35,
    texto_tempo
);


// ========================================
// BARRA DE MANA
// ========================================

escala = 0.2;

var largura_sprite = sprite_get_width(spr_mana_barra) * escala; 
var altura_sprite = sprite_get_height(spr_mana_barra) * escala;

var largura = largura_sprite - 85;
var altura = altura_sprite - 60;

// RESET
draw_set_color(c_white);

// Centro da tela
var centro_x = display_get_gui_width() * 0.82;

var x1 = (centro_x - largura * 0.5) + 22;
var y1 = 32;

var x2 = x1 + largura;
var y2 = y1 + altura;


// ========================================
// MANA
// ========================================

var objetivo = global.fases[global.fase_atual].mana_objetivo;
var mana = clamp(mana_visual, 0, objetivo)

var largura_preenchida = (mana / objetivo) * largura;


// ========================================
// FUNDO DA BARRA
// ========================================

var cor_fundo = make_color_rgb(15, 25, 55);
var cor_barra = make_color_rgb(70, 210, 255);

draw_set_color(cor_fundo);

draw_roundrect(
    x1,
    y1 + 3,
    x2,
    y2,
    false
);


// ========================================
// PREENCHIMENTO DA MANA
// ========================================

draw_set_color(cor_barra);

draw_roundrect(
    x1,
    y1 + 3,
    x1 + largura_preenchida,
    y2,
    false
);


// ========================================
// SPRITE DA MOLDURA
// ========================================

draw_set_color(c_white);

draw_sprite_ext(
    spr_mana_barra,
    0,
    centro_x,
    y1 + altura * 0.5,
    escala,
    escala,
    0,
    c_white,
    1
);


// ========================================
// DIVISÕES
// ========================================

var divisao_largura = largura / 3;

for (var i = 1; i < 3; i++)
{
    var xx = x1 + divisao_largura * i;
    var valor = round((objetivo / 3) * i);

    if (mana >= valor)
        draw_set_color(c_black);
    else
        draw_set_color(c_white);

    draw_line(
        xx,
        y1 + 3,
        xx,
        y2
    );
}

// ========================================
// NÚMEROS ANTES DAS DIVISÕES
// ========================================

draw_set_halign(fa_right);
draw_set_valign(fa_middle);

for (var i = 1; i <= 3; i++)
{
    var xx = x1 + divisao_largura * i;
    var valor = round((objetivo / 3) * i);

    var texto_x = xx - 8;
    var texto_y = (y1 + altura * 0.5) + 2;

    // ========================================
    // MANA ATINGIU O VALOR
    // ========================================

    if (mana >= valor)
    {
        // Contorno branco
        draw_set_color(c_black);

        draw_text(
            texto_x,
            texto_y,
            string(valor)
        );
    }
    
    else
    {
        draw_set_color(c_white);

        draw_text(
            texto_x,
            texto_y,
            string(valor)
        );
    }
}


// ========================================
// RESET
// ========================================

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);



// ---------------

// GRID
//var grid_size = 32;

//draw_set_alpha(0.25);
//draw_set_color(c_white);

//for (var xx = 0; xx < room_width; xx += grid_size) {
//    draw_line(xx, 0, xx, room_height);
//}

//for (var yy = 0; yy < room_height; yy += grid_size) {
//    draw_line(0, yy, room_width, yy);
//}


//// COLLISORS
//draw_set_alpha(0.4);
//draw_set_color(c_red);

//with (obj_colisao) {
//    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
//}

//draw_set_alpha(1);
