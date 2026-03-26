event_inherited();

//draw_set_color(c_red);
//draw_set_alpha(0.3);
//draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
//draw_set_alpha(1);

// Só desenha se o balão estiver visível
if (!item_data.balao_pedido.visivel) return;

// 🔹 Tamanho fixo do balão
var largura_balao = 150;
var altura_balao  = 92;

// Margem vertical acima do NPC
var deslocamento_y = offset_y != undefined ? offset_y : -50;

// Posição centralizada acima do NPC
var bx = x - largura_balao / 2;
var by = y + deslocamento_y - altura_balao - 10;

// 🔹 Desenha o balão (9-slice funciona aqui)
draw_sprite_stretched(spr_balao_pedido, 0, bx, by, largura_balao, altura_balao);

// 🔹 Desenha os itens dentro do balão
var pedido = item_data.pedido_atual;
var qtd = array_length(pedido);
if (qtd > 0)
{
    var margem = 16;
    var espacamento = 10;
    var tamanho_max_item = 28;

    // calcular escala baseado no maior sprite
    var maior_altura = 0;
    for (var i = 0; i < qtd; i++)
    {
        var spr = pedido[i].sprite;
        var h = sprite_get_height(spr);
        if (h > maior_altura) maior_altura = h;
    }

    var scale = tamanho_max_item / maior_altura;

    // calcular largura total dos itens
    var largura_itens = 0;
    for (var i = 0; i < qtd; i++)
    {
        var spr = pedido[i].sprite;
        largura_itens += sprite_get_width(spr) * scale;
        if (i > 0) largura_itens += espacamento;
    }

    var altura_itens = tamanho_max_item;

    // centraliza horizontalmente dentro do balão
    var pos_x = bx + (largura_balao - largura_itens)/2;

    for (var i = 0; i < qtd; i++)
    {
        var item = pedido[i];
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