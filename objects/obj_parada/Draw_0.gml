event_inherited();
//draw_self();

if (!ehAssento)
{
    draw_set_font(fnt_primaria);
    draw_set_valign(fa_top);
	
	var topo_npc = y;

	if (ehParavel && instance_exists(npcAtual))
	{
	    var escala_x_npc = abs(npcAtual.image_xscale);
	    var escala_y_npc = abs(npcAtual.image_yscale);

	    var offset_y_npc =
	        sprite_get_yoffset(npcAtual.sprite_index) * escala_y_npc;

	    topo_npc =
	        npcAtual.y - offset_y_npc;
	}

    // =============================
    // 📝 PALAVRA
    // =============================
    if (palavra.visivel)
    {
        var texto = palavra.texto;
        var draw_x = x;
        var draw_y;
		if (ehParavel && instance_exists(npcAtual))
		{
			draw_y = topo_npc - 20;
		}
		else
		{
			draw_y = y - 70;
		}

        // =============================
        // CONFIG
        // =============================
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
        scr_gerar_fonte(
            texto,
            draw_x,
            draw_y,
			TIPO_FONTE.ACAO,
			c_white,
			fa_center,
			texto,
            (eh_alvo || eh_candidata) ? global.digitado : "",
            bloqueada
        );
		
		if (em_fila)
		{
			var largura_sprite;
		    var altura_sprite;
		    var offset_x;
		    var offset_y;
		    var esquerda_sprite;
		    var topo_sprite;
		    var direita_sprite;
		    var baixo_sprite;
			
			if(ehParavel){
				largura_sprite = sprite_get_width(npcAtual.sprite_index) * abs(npcAtual.image_xscale);
			    altura_sprite  = sprite_get_height(npcAtual.sprite_index) * abs(npcAtual.image_yscale);

			    offset_x = sprite_get_xoffset(npcAtual.sprite_index) * abs(npcAtual.image_xscale);
			    offset_y = sprite_get_yoffset(npcAtual.sprite_index) * abs(npcAtual.image_yscale);

			    // Limites reais da sprite na tela
			    esquerda_sprite = npcAtual.x - offset_x;
			    topo_sprite = npcAtual.y - offset_y;

			    direita_sprite = (esquerda_sprite + largura_sprite) - 10;
			    baixo_sprite = (topo_sprite + altura_sprite) - 14;
			}else{
			    largura_sprite = sprite_get_width(subParadas[0].npcAtual.sprite_index) * abs(subParadas[0].npcAtual.image_xscale);
			    altura_sprite  = sprite_get_height(subParadas[0].npcAtual.sprite_index) * abs(subParadas[0].npcAtual.image_yscale);

			    offset_x = sprite_get_xoffset(subParadas[0].npcAtual.sprite_index) * abs(subParadas[0].npcAtual.image_xscale);
			    offset_y = sprite_get_yoffset(subParadas[0].npcAtual.sprite_index) * abs(subParadas[0].npcAtual.image_yscale);

			    // Limites reais da sprite na tela
			    esquerda_sprite = subParadas[0].npcAtual.x - offset_x;
			    topo_sprite = subParadas[0].npcAtual.y - offset_y;

			    direita_sprite = (esquerda_sprite + largura_sprite) - 10;
			    baixo_sprite = (topo_sprite + altura_sprite) - 14;
			}
			
			 // Estrela no canto inferior direito, levemente para dentro/cima
			draw_sprite_ext(
				spr_estrela,
				0,
				direita_sprite,
				baixo_sprite,
				0.085,
				0.085,
				0,
				c_white,
				1
				);
			}

			draw_set_alpha(1);
			draw_set_color(c_white);
    }

    // =============================
    // 💬 BALÃO + PEDIDO
    // =============================
    if (balao.visivel)
	{
	    // =========================================================
	    // CONFIGURAÇÃO GERAL
	    // =========================================================

	    var escala_balao_base = 0.3;

	    var offset_y = -10;
	    var palavra_y;
		if (ehParavel && instance_exists(npcAtual))
		{
		    palavra_y = topo_npc - 15;
		}
		else
		{
		    palavra_y = y - 65;
		}

	    var p = pedido.itens;
	    var qtd = array_length(p);

	    if (qtd > 0)
	    {
	        var margem = 16;
	        var espacamento = 10;

	        var eh_entregador = false;

	        if (instance_exists(npcAtual))
	        {
	            eh_entregador =
	                (npcAtual.variante == TIPO_NPC.HUMANO_ENTREGADOR);
	        }


	        // =========================================================
	        // 📦 PEDIDO NORMAL
	        // =========================================================

	        if (!eh_entregador)
	        {
	            // ESCALA DOS ITENS
	            // Todos os itens usam EXATAMENTE essa escala.
	            var escalaI = 0.1;

	            var largura_itens = 0;
	            var maior_altura_item = 0;

	            // -----------------------------------------------------
	            // CALCULAR TAMANHO DOS ITENS
	            // -----------------------------------------------------

	            for (var i = 0; i < qtd; i++)
	            {
	                var spr = p[i].sprite;

	                var item_w =
	                    sprite_get_width(spr) * escalaI;

	                var item_h =
	                    sprite_get_height(spr) * escalaI;

	                largura_itens += item_w;

	                maior_altura_item =
	                    max(maior_altura_item, item_h);

	                if (i > 0)
	                {
	                    largura_itens += espacamento;
	                }
	            }


	            // -----------------------------------------------------
	            // TAMANHO DO BALÃO
	            // -----------------------------------------------------

	            var largura_base =
	                (sprite_get_width(spr_balao_pedido) - 10)
	                * escala_balao_base;

	            var altura_base =
	                sprite_get_height(spr_balao_pedido)
	                * escala_balao_base;

	            largura_balao =
	                max(
	                    largura_base,
	                    largura_itens + margem * 2
	                );

	            altura_balao =
	                max(
	                    altura_base,
	                    maior_altura_item + margem * 2
	                );


	            // -----------------------------------------------------
	            // POSIÇÃO DO BALÃO
	            // -----------------------------------------------------

	            var by =
	                palavra_y
	                + offset_y
	                - altura_balao;

	            var bx =
	                x - largura_balao * 0.5;


	            // -----------------------------------------------------
	            // DESENHAR BALÃO
	            // -----------------------------------------------------

	            draw_sprite_stretched(
	                spr_balao_pedido,
	                0,
	                bx,
	                by,
	                largura_balao,
	                altura_balao
	            );


	            // -----------------------------------------------------
	            // DESENHAR ITENS
	            // -----------------------------------------------------

	            var pos_x =
	                bx
	                + (largura_balao - largura_itens) * 0.5;

	            var centro_y =
	                by
	                + altura_balao * 0.5;

	            for (var i = 0; i < qtd; i++)
	            {
	                var spr = p[i].sprite;

	                var item_w =
	                    sprite_get_width(spr) * escalaI;

	                draw_sprite_ext(
	                    spr,
	                    0,
	                    pos_x + item_w * 0.5,
	                    centro_y,
	                    escalaI,
	                    escalaI,
	                    0,
	                    c_white,
	                    1
	                );

	                pos_x +=
	                    item_w
	                    + espacamento;
	            }
	        }


	        // =========================================================
	        // 📦 ENTREGADOR
	        // =========================================================

	        else
	        {
	            var saco = p[0];
	            var saco_spr = saco.sprite;


	            // -----------------------------------------------------
	            // CONFIGURAÇÃO DO SACO
	            // -----------------------------------------------------

	            // Escala FIXA do saco
	            var saco_scale = 0.1;

	            var opacidade_saco = 0.86;


	            // -----------------------------------------------------
	            // CONFIGURAÇÃO DOS ITENS
	            // -----------------------------------------------------

	            // Todos os itens da coluna usam a MESMA escala.
	            // Menor que o saco.
	            var item_scale = 0.07;

	            var espacamento_vertical = 2;
	            var opacidade_item = 1;


	            // -----------------------------------------------------
	            // TAMANHO DO SACO
	            // -----------------------------------------------------

	            var saco_w =
	                sprite_get_width(saco_spr)
	                * saco_scale;

	            var saco_h =
	                sprite_get_height(saco_spr)
	                * saco_scale;


	            // -----------------------------------------------------
	            // CALCULAR TAMANHO DA COLUNA
	            // -----------------------------------------------------

	            var maior_item_w = 0;
	            var altura_itens = 0;

	            for (var i = 1; i < qtd; i++)
	            {
	                var spr = p[i].sprite;

	                var item_w =
	                    sprite_get_width(spr)
	                    * item_scale;

	                var item_h =
	                    sprite_get_height(spr)
	                    * item_scale;

	                maior_item_w =
	                    max(maior_item_w, item_w);

	                altura_itens += item_h;

	                if (i > 1)
	                {
	                    altura_itens +=
	                        espacamento_vertical;
	                }
	            }


	            // -----------------------------------------------------
	            // TAMANHO DO CONTEÚDO
	            // -----------------------------------------------------

	            var largura_conteudo =
	                max(saco_w, maior_item_w);

	            var altura_conteudo =
	                max(saco_h, altura_itens);


	            // -----------------------------------------------------
	            // TAMANHO DO BALÃO
	            // -----------------------------------------------------

	            var largura_base =
	                (sprite_get_width(spr_balao_pedido) - 10)
	                * escala_balao_base;

	            var altura_base =
	                sprite_get_height(spr_balao_pedido)
	                * escala_balao_base;

	            largura_balao =
	                max(
	                    largura_base,
	                    largura_conteudo + margem * 2
	                );

	            altura_balao =
	                max(
	                    altura_base,
	                    altura_conteudo + margem * 2
	                );


	            // -----------------------------------------------------
	            // POSIÇÃO DO BALÃO
	            // -----------------------------------------------------

	            var by =
	                palavra_y
	                + offset_y
	                - altura_balao;

	            var bx =
	                x - largura_balao * 0.5;


	            // -----------------------------------------------------
	            // CENTRO DO BALÃO
	            // -----------------------------------------------------

	            var centro_x =
	                bx + largura_balao * 0.5;

	            var centro_y =
	                by + altura_balao * 0.5;


	            // -----------------------------------------------------
	            // DESENHAR BALÃO
	            // -----------------------------------------------------

	            draw_sprite_stretched(
	                spr_balao_pedido,
	                0,
	                bx,
	                by,
	                largura_balao,
	                altura_balao
	            );


	            // -----------------------------------------------------
	            // DESENHAR SACO
	            // -----------------------------------------------------

	            draw_sprite_ext(
	                saco_spr,
	                0,
	                centro_x,
	                centro_y,
	                saco_scale,
	                saco_scale,
	                0,
	                c_white,
	                opacidade_saco
	            );


	            // -----------------------------------------------------
	            // DESENHAR ITENS
	            // -----------------------------------------------------

	            var y_inicial =
	                centro_y
	                - altura_itens * 0.5;

	            for (var i = 1; i < qtd; i++)
	            {
	                var spr = p[i].sprite;

	                var item_w =
	                    sprite_get_width(spr)
	                    * item_scale;

	                var item_h =
	                    sprite_get_height(spr)
	                    * item_scale;


	                draw_sprite_ext(
	                    spr,
	                    0,
	                    centro_x,
	                    y_inicial + item_h * 0.5,
	                    item_scale,
	                    item_scale,
	                    0,
	                    c_white,
	                    opacidade_item
	                );


	                y_inicial +=
	                    item_h
	                    + espacamento_vertical;
	            }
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
    //for (var i = 0; i < array_length(subParadas); i++)
    //{
    //    var a = subParadas[i];

    //    if (instance_exists(a) && instance_exists(a.npcAtual))
    //    {
    //        npc_para_barra = a.npcAtual;
    //        break;
    //    }
    //}
	
	if (array_length(subParadas) > 0)
    {
        var a = subParadas[0];

        if (instance_exists(a) && instance_exists(a.npcAtual))
        {
            npc_para_barra = a.npcAtual;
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

        var offset_y_barra;
		if (ehParavel && instance_exists(npc_para_barra))
		{
		    var topo_barra =
		        npc_para_barra.y
		        - sprite_get_yoffset(npc_para_barra.sprite_index)
		        * abs(npc_para_barra.image_yscale);

		    offset_y_barra = topo_barra - 30;
		}
		else
		{
		    offset_y_barra = y - 80;
		}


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