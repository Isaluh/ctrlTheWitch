draw_self();

if (!ehAssento && palavra.visivel) 
{
    var y_txt = ehParavel ? y - 100 : y - 60;
    var txt_x = x - string_width(palavra.texto) / 2;
    draw_text(txt_x, y_txt, palavra.texto);
}

if (!ehAssento && balao.visivel)
{
    // 🔹 Tamanho fixo do balão
    var largura_balao = 150;
    var altura_balao  = 92;

    // Margem vertical acima da palavra
    var offset_y = -10; // distância extra entre palavra e balão
    var palavra_y = ehParavel ? y - 100 : y - 60; // fallback se não houver palavra
    var by = palavra_y + offset_y - altura_balao;

    var bx = x - largura_balao / 2;

    // 🔹 Desenha o balão (9-slice funciona aqui)
    draw_sprite_stretched(spr_balao_pedido, 0, bx, by, largura_balao, altura_balao);

    // 🔹 Desenha os itens dentro do balão
    var p = pedido.itens;
    var qtd = array_length(p);
    if (qtd > 0)
    {
        var margem = 16;
        var espacamento = 10;
        var tamanho_max_item = 28;

        // calcular escala baseado no maior sprite
        var maior_altura = 0;
        for (var i = 0; i < qtd; i++)
        {
            var spr = p[i].sprite;
            var h = sprite_get_height(spr);
            if (h > maior_altura) maior_altura = h;
        }

        var scale = tamanho_max_item / maior_altura;

        // calcular largura total dos itens
        var largura_itens = 0;
        for (var i = 0; i < qtd; i++)
        {
            var spr = p[i].sprite;
            largura_itens += sprite_get_width(spr) * scale;
            if (i > 0) largura_itens += espacamento;
        }

        // centraliza horizontalmente dentro do balão
        var pos_x = bx + (largura_balao - largura_itens)/2;

        for (var i = 0; i < qtd; i++)
        {
            var item = p[i];
            var spr = item.sprite;

            var item_w = sprite_get_width(spr) * scale;
            var item_h = sprite_get_height(spr) * scale;

            draw_sprite_ext(
                spr,
                0,
                pos_x + item_w/2,
                by + altura_balao/2,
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

if(npcAtual == noone) exit;

var npc_para_barra;
if (ehAssento && paradaPai != noone && array_length(paradaPai.subParadas) > 0)
{
    // pega o npcAtual do primeiro assento da mesa
    var primeiro_assento_id = paradaPai.subParadas[0];
    with (id == primeiro_assento_id) {
        npc_para_barra = npcAtual;
    }
}
else
{
    npc_para_barra = npcAtual;
}

if (npc_para_barra != noone && npc_para_barra.estado == ESTADO_NPC.ESPERANDO_PEDIDO)
{
    var barra_largura = 60;
    var barra_altura = 8;
    var offset_y_barra = ehParavel ? y - 110 : y - 70;

    var perc = clamp(npc_para_barra.tempo.correndo / npc_para_barra.tempo.max, 0, 1);

    var bx_barra = x - barra_largura/2;
    var by_barra = offset_y_barra;

    // fundo da barra
    draw_set_color(c_black);
    draw_rectangle(bx_barra - 1, by_barra - 1, bx_barra + barra_largura + 1, by_barra + barra_altura + 1, false);

    // barra de progresso
    draw_set_color(c_yellow);
    draw_rectangle(bx_barra, by_barra, bx_barra + barra_largura * perc, by_barra + barra_altura, false);

    draw_set_color(c_white); // reset
}