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
    var scale = 0.5; 
    draw_sprite_ext(spr_tela_info_fase, 0, cx, cy, scale, scale, 0, c_white, 1);

    draw_set_font(fnt_witch);
    draw_set_valign(fa_middle);

    // ===============================
    // ESCOLHER LAYOUT
    // ===============================
    var lista_info;

    if (estado == ESTADO_JOGO.INICIO_FASE)
        lista_info = info_inicio_fase;
    else if (estado == ESTADO_JOGO.FIM_FASE)
        lista_info = info_fim_fase;
    else if (estado == ESTADO_JOGO.PAUSE)
        lista_info = info_pause_fase;

    // ===============================
    // DESENHAR ELEMENTOS
    // ===============================
    for (var i = 0; i < ds_list_size(lista_info); i++)
    {
        var item = lista_info[| i];

        var texto = item.texto;
        var draw_x = item.x * w;
        var draw_y = item.y * h;

        var align = variable_struct_exists(item, "align") ? item.align : fa_center;
        var rotacao = variable_struct_exists(item, "rotacao") ? item.rotacao : 0;
        var color = variable_struct_exists(item, "color") ? item.color : c_white;
        var spacing = variable_struct_exists(item, "spacing") ? item.spacing : 2;
        var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
        var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
        var eh_opcao = variable_struct_exists(item, "acao");

        draw_set_alpha(bloqueada ? 0.7 : 1);

        // ===============================
        // DESENHOS ESPECIAIS (ex: barra)
        // ===============================
        if (variable_struct_exists(item, "desenho") && visivel)
        {
            if (item.desenho == "mana_bar")
            {
                var largura = 300;
                var altura = 26;

                var x1 = draw_x - largura * 0.5;
                var y1 = draw_y;
                var x2 = x1 + largura;
                var y2 = y1 + altura;

                var objetivo = global.fases[global.fase_atual].mana_objetivo;
				var mana;
				if(global.estado_fase.mana_pego == 0){
					mana = clamp(mana_visual, 0, objetivo);
				}
				else{
					mana = clamp(global.estado_fase.mana_pego, 0, objetivo);
				}
                

                var largura_preenchida = (mana / objetivo) * largura;

                var alpha_bg =
					(global.estado_atual_jogo == ESTADO_JOGO.INICIO_FASE) ? 0.3 : 0.5;

				draw_set_color(c_black);
				draw_set_alpha(alpha_bg);
				draw_roundrect(x1, y1, x2, y2, false);
				draw_set_alpha(1);

               var cor_barra = make_color_rgb(70, 210, 255);

				draw_set_color(cor_barra);
				draw_roundrect(x1, y1, x1 + largura_preenchida, y2, false);

				var divisao_largura = largura / 3;
				var valor_divisao = objetivo / 3;

				draw_set_halign(fa_center);
				draw_set_valign(fa_top);

                for (var j = 1; j <= 3; j++)
                {
                    var xx = x1 + divisao_largura * j;
                    var valor = round(valor_divisao * j);

                    draw_set_color(c_black);
					
					if (j < 3)
					{
					    draw_line(xx, y1, xx, y2);
					}
                    //draw_text(xx, y2 + 6, string(valor));

                   //if (mana >= valor)
					//    draw_set_color(make_color_rgb(70, 210, 255));
					//else
					//    draw_set_color(c_black);

					draw_text(xx, y2 + 6, string(valor));
                }
            }
        }

        // ===============================
        // TEXTO / OPÇÕES
        // ===============================
        if (eh_opcao && visivel)
        {
            var alvo = item.acao;
            var match = (string_pos(global.digitado, alvo) > 0);

            scr_palavra_espacada(
                texto,
                draw_x,
                draw_y,
                color,
                align,
                spacing,
                match ? global.digitado : "",
                bloqueada,
                rotacao
            );
        }
        else if (visivel)
        {
            scr_palavra_espacada(
                texto,
                draw_x,
                draw_y,
                color,
                align,
                spacing
            );
        }

        draw_set_alpha(1);
    }

    // reset
    draw_set_color(c_white);
    draw_set_halign(fa_left);
}


// ===== VELA DE TEMPO =====
if (estado == ESTADO_JOGO.FASE) {
    var tempo_total = global.fases[global.fase_atual].tempo;
    var tempo_passado = global.estado_fase.tempo_correndo;
    var tempo_restante = max(0, tempo_total - tempo_passado);

    var texto_tempo = scr_tempo_formatado(tempo_restante);

    var vela_x = 29;               
    var vela_y = 213;              
    var vela_largura = 60;        
    var vela_altura = 300;        

    var proporcao_restante = tempo_restante / tempo_total;
    var altura_visivel = vela_altura * proporcao_restante;

    draw_sprite_stretched(
        spr_vela_tempo, 0,
        vela_x,
        vela_y + (vela_altura - altura_visivel),
        vela_largura,
        altura_visivel
    );

    draw_set_font(fnt_witch);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_text(vela_x + vela_largura * 0.5, vela_y + vela_altura + 10, texto_tempo);
}


// ===== MANA DURANTE A FASE =====
if (global.estado_atual_jogo != ESTADO_JOGO.FASE) exit;

var margem = 32;
var largura = 300;
var altura = 26;

var x1 = display_get_gui_width() - largura - margem;
var y1 = margem;
var x2 = x1 + largura;
var y2 = y1 + altura;

var objetivo = global.fases[global.fase_atual].mana_objetivo;
var mana = clamp(mana_visual, 0, objetivo);

var largura_preenchida = (mana / objetivo) * largura;

var cor_fundo = make_color_rgb(15, 25, 55);
var cor_barra = make_color_rgb(70, 210, 255);

draw_set_color(cor_fundo);
draw_roundrect(x1, y1, x2, y2, false);

draw_set_color(cor_barra);
draw_roundrect(x1, y1, x1 + largura_preenchida, y2, false);

// divisões
var divisao_largura = largura / 3;
var valor_divisao = objetivo / 3;

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

for (var i = 1; i <= 3; i++)
{
    var xx = x1 + divisao_largura * i;
    var valor = round(valor_divisao * i);

    // linha sempre branca
    draw_set_color(c_white);

    if (i < 3)
    {
        draw_line(xx, y1, xx, y2);
    }

    // número muda de cor
    if (mana >= valor)
        draw_set_color(make_color_rgb(70, 210, 255));
    else
        draw_set_color(c_white);

    draw_text(xx, y2 + 6, string(valor));
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);