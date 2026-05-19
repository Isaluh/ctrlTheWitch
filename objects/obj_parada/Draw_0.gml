   event_inherited();
//draw_self();

if (!ehAssento)
{
    draw_set_font(fnt_witch);
    draw_set_valign(fa_top);

    // =============================
    // 📝 PALAVRA
    // =============================
    if (palavra.visivel)
    {
        var texto = palavra.texto;
        var draw_x = x;
        var draw_y = ehParavel ? y - 100 : y - 60;

        // =============================
        // CONFIG
        // =============================
        var align = fa_center;
        var spacing = 2;
        var rotacao = 0;
        var bloqueada = palavra.bloqueada;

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

        draw_set_alpha(bloqueada ? 0.8 : 1);

        // =============================
        // PALAVRA ESPAÇADA
        // =============================
        scr_palavra_espacada(
            texto,
            draw_x,
            draw_y,
            cor_normal,
            align,
            spacing,
            // trecho digitado
            (eh_alvo || eh_candidata) ? global.digitado : "",
            bloqueada,
            rotacao
        );

        draw_set_alpha(1);
        draw_set_color(c_white);
    }

    // =============================
    // 💬 BALÃO + PEDIDO
    // =============================
    if (balao.visivel)
    {
        var escala = 0.3;

        var largura_balao = (sprite_get_width(spr_balao_pedido) - 10) * escala;
        var altura_balao  = sprite_get_height(spr_balao_pedido) * escala;

        var offset_y = -10;

        var palavra_y = ehParavel ? y - 95 : y - 55;

        var by = palavra_y + offset_y - altura_balao;
        var bx = x - largura_balao / 2;

        draw_sprite_stretched(
            spr_balao_pedido,
            0,
            bx,
            by,
            largura_balao,
            altura_balao
        );

        var p = pedido.itens;
        var qtd = array_length(p);

        if (qtd > 0)
        {
            var margem = 16;
            var espacamento = 10;
            var tamanho_max_item = 28;

            // =============================
            // MAIOR ALTURA
            // =============================
            var maior_altura = 0;

            for (var i = 0; i < qtd; i++)
            {
                var h = sprite_get_height(p[i].sprite);

                if (h > maior_altura)
                    maior_altura = h;
            }

            // =============================
            // SCALE
            // =============================
            var scale = tamanho_max_item / maior_altura;

            // =============================
            // LARGURA TOTAL
            // =============================
            var largura_itens = 0;

            for (var i = 0; i < qtd; i++)
            {
                var spr = p[i].sprite;

                largura_itens += sprite_get_width(spr) * scale;

                if (i > 0)
                    largura_itens += espacamento;
            }

            // =============================
            // AJUSTE BALÃO
            // =============================
            largura_balao = largura_itens + margem * 2;

            bx = x - largura_balao / 2;

            // =============================
            // POSIÇÃO INICIAL
            // =============================
            var pos_x = bx + (largura_balao - largura_itens) / 2;

            // =============================
            // DESENHAR ITENS
            // =============================
            for (var i = 0; i < qtd; i++)
            {
                var spr = p[i].sprite;

                var item_w = sprite_get_width(spr) * scale;
                var item_h = sprite_get_height(spr) * scale;

                draw_sprite_ext(
                    spr,
                    0,
                    pos_x + item_w * 0.5,
                    by + altura_balao * 0.5,
                    scale,
                    scale,
                    0,
                    c_white,
                    1
                );

                pos_x += item_w + espacamento;
            }
        }
    }
}

// =============================
// 🎯 DEFINIR NPC PARA BARRA
// =============================
var npc_para_barra = noone;

if (ehParavel && paradaPai == noone)
{
    if (instance_exists(npcAtual))
    {
        npc_para_barra = npcAtual;
    }
}
else
{
    for (var i = 0; i < array_length(subParadas); i++)
    {
        var a = subParadas[i];

        if (instance_exists(a) && instance_exists(a.npcAtual))
        {
            npc_para_barra = a.npcAtual;
            break;
        }
    }
}

// =============================
// ⏳ BARRA DE PACIÊNCIA
// =============================
if (instance_exists(npc_para_barra))
{
    if (npc_para_barra.estado == ESTADO_NPC.ESPERANDO_PEDIDO)
    {
        var barra_largura = 60;
        var barra_altura = 8;

        var offset_y_barra = ehParavel ? y - 110 : y - 70;

        var perc = clamp(
            npc_para_barra.tempo.correndo / npc_para_barra.tempo.max,
            0,
            1
        );

        var bx_barra = x - barra_largura * 0.5;
        var by_barra = offset_y_barra;

        // fundo
        draw_set_color(c_black);

        draw_rectangle(
            bx_barra - 1,
            by_barra - 1,
            bx_barra + barra_largura + 1,
            by_barra + barra_altura + 1,
            false
        );

        // preenchimento
        draw_set_color(c_yellow);

        draw_rectangle(
            bx_barra,
            by_barra,
            bx_barra + barra_largura * perc,
            by_barra + barra_altura,
            false
        );

        draw_set_color(c_white);
    }
}

// =============================
// RESET
// =============================
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);