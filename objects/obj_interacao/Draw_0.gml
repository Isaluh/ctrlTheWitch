if (!visivel) exit;

draw_self();

if(tipo_interacao == TIPO_INTERACAO.ITEM && palavra.visivel) {
	var y_txt = y + -50;
	var txt_x = x - string_width(palavra.texto) / 2;


	draw_text(txt_x, y_txt, palavra.texto);
}


//BALAO NPC (PAGANDO)

//// Só desenha se o balão estiver visível
//if (!item_data.balao_pedido.visivel) return;

//// 🔹 Tamanho fixo do balão
//var largura_balao = 150;
//var altura_balao  = 92;

//// Margem vertical acima do NPC
//var deslocamento_y = offset_y != undefined ? offset_y : -50;

//// Posição centralizada acima do NPC
//var bx = x - largura_balao / 2;
//var by = y + deslocamento_y - altura_balao - 10;

//// 🔹 Desenha o balão
//draw_sprite_stretched(spr_balao_pedido, 0, bx, by, largura_balao, altura_balao);

//// 🔹 DESENHA APENAS UM ITEM (spr_mana)
//var tamanho_max_item = 28;

//// pega tamanho do sprite
//var spr = spr_mana;
//var scale = tamanho_max_item / sprite_get_height(spr);

//// desenha centralizado no balão
//draw_sprite_ext(
//    spr,
//    0,
//    bx + largura_balao / 2,
//    by + altura_balao / 2,
//    scale,
//    scale,
//    0,
//    c_white,
//    1
//);