draw_self();

if (!ehAssento)
{
    // =============================
    // 📝 PALAVRA
    if (palavra.visivel)
    {
        var y_txt = ehParavel ? y - 100 : y - 60;
        var txt_x = x - string_width(palavra.texto) / 2;
        var len = string_length(global.digitado);

        // 🔒 BLOQUEADA
        if (palavra.bloqueada)
        {
            draw_set_alpha(0.8);
            draw_set_color(c_white);
            draw_text(txt_x, y_txt, palavra.texto);

            draw_set_alpha(1);
        }
        // 🎯 ALVO
        else if (global.alvo == id)
        {
            draw_text_color(
                txt_x, y_txt,
                string_copy(palavra.texto, 1, len),
                c_lime, c_lime, c_lime, c_lime, 1
            );

            draw_text(
                txt_x + string_width(string_copy(palavra.texto, 1, len)),
                y_txt,
                string_copy(palavra.texto, len + 1, string_length(palavra.texto))
            );
        }
        // 🟢 CANDIDATA
        else if (ds_list_find_index(global.palavras_validas, id) != -1)
        {
            var verde = make_color_rgb(0, 200, 0);

            draw_text_color(
                txt_x, y_txt,
                string_copy(palavra.texto, 1, len),
                verde, verde, verde, verde, 1
            );

            draw_text(
                txt_x + string_width(string_copy(palavra.texto, 1, len)),
                y_txt,
                string_copy(palavra.texto, len + 1, string_length(palavra.texto))
            );
        }
        // ⚪ NORMAL
        else
        {
            draw_set_color(c_white);
            draw_text(txt_x, y_txt, palavra.texto);
        }

        draw_set_color(c_white);
        draw_set_alpha(1);
    }

    // =============================
    // 💬 BALÃO + PEDIDO
    if (balao.visivel)
    {
		var escala = 0.3
        var largura_balao = (sprite_get_width(spr_balao_pedido) - 10) * escala;
        var altura_balao  = sprite_get_height(spr_balao_pedido) * escala;
		
        var offset_y = -10;
        var palavra_y = ehParavel ? y - 95 : y - 55;
        var by = palavra_y + offset_y - altura_balao;
        var bx = x - largura_balao / 2;

        draw_sprite_stretched(spr_balao_pedido, 0, bx, by, largura_balao, altura_balao);

        var p = pedido.itens;
	    var qtd = array_length(p);

	    if (qtd > 0) {
	        var margem = 16;
	        var espacamento = 10;
	        var tamanho_max_item = 28;

	        // Encontrar a maior altura dos itens
	        var maior_altura = 0;
	        for (var i = 0; i < qtd; i++) {
	            var h = sprite_get_height(p[i].sprite);
	            if (h > maior_altura) maior_altura = h;
	        }

	        // Calcula o scale para os itens
	        var scale = tamanho_max_item / maior_altura;

	        // Calcula a largura total dos itens
	        var largura_itens = 0;
	        for (var i = 0; i < qtd; i++) {
	            var spr = p[i].sprite;
	            largura_itens += sprite_get_width(spr) * scale;
	            if (i > 0) largura_itens += espacamento;  // Espaçamento entre os itens
	        }

	        // Ajusta a largura do balão para se ajustar aos itens
	        largura_balao = largura_itens + margem * 2;

	        // Recalcula a posição x do balão para centralizar os itens
	        bx = x - largura_balao / 2;

	        // Posiciona os itens dentro do balão
	        var pos_x = bx + (largura_balao - largura_itens) / 2;

	        for (var i = 0; i < qtd; i++) {
	            var spr = p[i].sprite;

	            var item_w = sprite_get_width(spr) * scale;
	            var item_h = sprite_get_height(spr) * scale;

	            // Desenha o item dentro do balão
	            draw_sprite_ext(
	                spr,
	                0,
	                pos_x + item_w / 2,
	                by + altura_balao / 2,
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
if (instance_exists(npc_para_barra))
{
    if (npc_para_barra.estado == ESTADO_NPC.ESPERANDO_PEDIDO)
    {
        var barra_largura = 60;
        var barra_altura = 8;

        var offset_y_barra = ehParavel ? y - 110 : y - 70;

        var perc = clamp(
            npc_para_barra.tempo.correndo / npc_para_barra.tempo.max,
            0, 1
        );

        var bx_barra = x - barra_largura / 2;
        var by_barra = offset_y_barra;

        draw_set_color(c_black);
        draw_rectangle(
            bx_barra - 1, by_barra - 1,
            bx_barra + barra_largura + 1, by_barra + barra_altura + 1,
            false
        );

        draw_set_color(c_yellow);
        draw_rectangle(
            bx_barra, by_barra,
            bx_barra + barra_largura * perc, by_barra + barra_altura,
            false
        );

        draw_set_color(c_white);
    }
}