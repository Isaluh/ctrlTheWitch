var estado = global.estado_atual_jogo;

if (estado == ESTADO_JOGO.INICIO_FASE 
|| estado == ESTADO_JOGO.FIM_FASE 
|| estado == ESTADO_JOGO.PAUSE)
{
    var w = display_get_gui_width();
    var h = display_get_gui_height();
    var cx = w * 0.5;
    var cy = h * 0.5;

    // Fundo escuro
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_rectangle(0, 0, w, h, false);
    draw_set_alpha(1);

   // Sprite
    var spr = spr_tela_info_fase;
    var sw = sprite_get_width(spr);
    var sh = sprite_get_height(spr);

	var scale = 0.5; 
	draw_sprite_ext(spr_tela_info_fase, 0, cx, cy, scale, scale, 0, c_white, 1);

    draw_set_font(fnt_witch);
    draw_set_valign(fa_middle);

    // Escolhe listas
    var lista_info;
    var lista_opcoes;

    if (estado == ESTADO_JOGO.INICIO_FASE)
    {
        lista_info = info_inicio_fase;
        lista_opcoes = opcoes_inicio_fase;
    }
    else if (estado == ESTADO_JOGO.FIM_FASE)
    {
        lista_info = info_fim_fase;
        lista_opcoes = opcoes_fim_fase;
    }
    else if (estado == ESTADO_JOGO.PAUSE)
    {
        lista_info = pause_fase;
        lista_opcoes = opcoes_pause_fase;
    }

    var espacamento = 40;
    var total = array_length(lista_info);
    var inicio_y = cy - ((total - 1) * espacamento) * 0.5;

    for (var i = 0; i < total; i++)
    {
        var texto_visual = lista_info[i];
        var y_pos = inicio_y + i * espacamento;

        // 🔥 pega o digitável pelo índice
        var texto_digitavel = undefined;

        if (i < ds_list_size(lista_opcoes))
        {
            texto_digitavel = ds_list_find_value(lista_opcoes, i);
        }

        var eh_opcao = (texto_digitavel != undefined);

        if (eh_opcao)
        {
            var len = string_length(global.digitado);

            var palavra_valida = false;

            if (ds_list_find_index(global.palavras_validas, texto_digitavel) != -1)
                palavra_valida = true;

            if (global.alvo == texto_digitavel)
                palavra_valida = true;

            if (palavra_valida && len > 0)
            {
                draw_set_halign(fa_left);

                var largura_total = string_width(texto_visual);
                var x_esquerda = cx - largura_total * 0.5;

                var parte_verde = string_copy(texto_visual, 1, len);
                var resto = string_copy(texto_visual, len + 1, string_length(texto_visual));

                // Parte verde
                draw_text_color(
                    x_esquerda,
                    y_pos,
                    parte_verde,
                    c_lime, c_lime, c_lime, c_lime,
                    1
                );

                // Resto preto
                draw_set_color(c_black);
                draw_text(
                    x_esquerda + string_width(parte_verde),
                    y_pos,
                    resto
                );
            }
            else
            {
                draw_set_halign(fa_center);
                draw_set_color(c_black);
                draw_text(cx, y_pos, texto_visual);
            }
        }
        else
        {
            // Texto não digitável
            draw_set_halign(fa_center);
            draw_set_color(c_black);
            draw_text(cx, y_pos, texto_visual);
        }
    }

    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}


////Tempo
//if (estado == ESTADO_JOGO.FASE) {
//    var tempo_total = global.fases[global.fase_atual].tempo;
//    var tempo_passado = global.estado_fase.tempo_correndo;
//    var tempo_restante = max(0, tempo_total - tempo_passado);

//    var texto_tempo = scr_tempo_formatado(tempo_restante);

//    draw_set_font(fnt_witch);
//    draw_set_color(c_white);
//    draw_set_halign(fa_left);
//    draw_set_valign(fa_top);
//    draw_text(40, 226, texto_tempo);
//}

// ===== VELA DE TEMPO =====
if (estado == ESTADO_JOGO.FASE) {
    var tempo_total = global.fases[global.fase_atual].tempo;
    var tempo_passado = global.estado_fase.tempo_correndo;
    var tempo_restante = max(0, tempo_total - tempo_passado);

    var texto_tempo = scr_tempo_formatado(tempo_restante);

    // Posição da vela
    var vela_x = 29;               
    var vela_y = 213;              // mais para cima
    var vela_largura = 60;        // maior largura
    var vela_altura = 300;        // maior altura

    // Calcula altura visível da vela (quanto já "queimou")
    var proporcao_restante = tempo_restante / tempo_total;
    var altura_visivel = vela_altura * proporcao_restante;

    // Desenha a vela "acesa" usando sprite esticado
    draw_sprite_stretched(
        spr_vela_tempo, 0,
        vela_x,
        vela_y + (vela_altura - altura_visivel), // começa de cima
        vela_largura,
        altura_visivel
    );

    // Texto do tempo embaixo da vela
    draw_set_font(fnt_witch);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_text(vela_x + vela_largura * 0.5, vela_y + vela_altura + 10, texto_tempo);
}

// mana
if (global.estado_atual_jogo != ESTADO_JOGO.FASE) exit;

var margem = 32;
var largura = 300;
var altura = 26;

// posição canto superior direito
var x1 = display_get_gui_width() - largura - margem;
var y1 = margem;
var x2 = x1 + largura;
var y2 = y1 + altura;

var objetivo = global.fases[global.fase_atual].mana_objetivo;
var mana = clamp(mana_visual, 0, objetivo);

// porcentagem preenchida
var largura_preenchida = (mana / objetivo) * largura;

// ===== CORES =====
var cor_fundo = make_color_rgb(15, 25, 55);
var cor_barra = make_color_rgb(70, 210, 255);

// fundo
draw_set_color(cor_fundo);
draw_roundrect(x1, y1, x2, y2, false);

// preenchimento
draw_set_color(cor_barra);
draw_roundrect(x1, y1, x1 + largura_preenchida, y2, false);

// ===== DIVISÕES =====
var divisao_largura = largura / 3;
var valor_divisao = objetivo / 3;

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

for (var i = 1; i <= 3; i++)
{
    var xx = x1 + divisao_largura * i;
    var valor = round(valor_divisao * i);
    
    // ===== DESENHAR BARRINHA (só 15 e 30) =====
    if (i < 3)
    {
        draw_set_color(c_white);
        draw_line(xx, y1, xx, y2);
    }
    
    // ===== PINTAR NÚMERO SE JÁ PASSOU =====
    if (mana >= valor)
        draw_set_color(make_color_rgb(70, 210, 255)); // dourado ativado
    else
        draw_set_color(c_white); // ainda não atingido
    
    draw_text(xx, y2 + 6, string(valor));
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);