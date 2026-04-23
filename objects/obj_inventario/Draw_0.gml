//draw_sprite(slot_sprite, 0, x, y);
draw_self()

// ===============================
// DESENHA ITEM NO SLOT
// ===============================
if (slot_index < ds_list_size(global.inventario))
{
    var item = global.inventario[| slot_index];

    // Coordenadas do centro do slot
    var cx = x + sprite_width  / 2;
    var cy = y + sprite_height / 2;

    // Obtém as dimensões do sprite do item
    var spr_w = sprite_get_width(item.sprite);
    var spr_h = sprite_get_height(item.sprite);

    // Calcula a escala para o item caber dentro do slot com margem de 0.5
    var scale_x = sprite_width / spr_w;
    var scale_y = sprite_height / spr_h;

    var scale = min(scale_x, scale_y) * 0.5; // 0.5 = margem para que o item não ultrapasse os limites

    // Calcula as coordenadas para centralizar o item no slot
    var offset_x = (sprite_width  - spr_w * scale) / 2;
    var offset_y = (sprite_height - spr_h * scale) / 2;

    // Desenha o item centralizado dentro do slot com a escala definida
    draw_sprite_ext(
        item.sprite,        // Sprite do item
        0,                  // Frame do sprite (0 se for um único frame)
        cx - offset_x,      // Posição X ajustada para centralizar
        cy - offset_y,      // Posição Y ajustada para centralizar
        scale,              // Escala aplicada
        scale,              // Escala aplicada para largura e altura
        0,                  // Sem rotação
        c_white,            // Cor (branco)
        1                   // Alpha (opacidade)
    );
}