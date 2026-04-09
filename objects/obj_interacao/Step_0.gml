if(tipo_interacao == TIPO_INTERACAO.NPC){
	switch(estado)
	{
	    // 🟡 1. Indo até a parada inicial
	    case ESTADO_NPC.INDO_PARADA:
	    {
	        var p = parada;

	        if (p != noone && instance_exists(p))
	        {
	            var dx = p.area_x;
	            var dy = p.area_y;

	            var dist = point_distance(x, y, dx, dy);

	            if (dist > 4)
	            {
	                mp_potential_step(dx, dy, velocidade, false);
	            }
	            else
	            {
	                x = dx;
	                y = dy;

	                speed = 0;
	                hspeed = 0;
	                vspeed = 0;

	                estado = ESTADO_NPC.ESPERANDO_PEDIDO;
	            }
	        }
	    }
	    break;

	    // 🟢 2. Esperando pedido
	    case ESTADO_NPC.ESPERANDO_PEDIDO:
	    {
			
			var dec_por_frame = 0.1;
		    tempo.correndo = max(tempo.correndo - dec_por_frame, 0);

		    // Opcional: se acabar a paciência, NPC vai embora
		    if (tempo.correndo <= 0)
		    {
		        estado = ESTADO_NPC.SAINDO;
				//var p = 0
				//if(parada.ehAssento){
				//	p = parada.paradaPai
				//	parada.disponivel = true
				//	parada.npcAtual = noone
				//}else{
				//	p = parada
				//}
				//scr_devolver_palavra(p.palavra.original)
				//p.disponivel = true
				//p.balao.visivel = false
				//p.palavra.texto = ""
				//p.palavra.visivel = false
				//p.palavra.bloqueada = true
				//p.pedido.itens = []
				//p.pedido.visivel = false
				//p.npcAtual = noone
				//p.palavra.original = ""
		    }
			
			
	//        if (palavra_final == "")
	//        {
	//            var nova_palavra = scr_pegar_palavra();

	//            var regra = global.regras_npc[tipo_npc];
	//            if (is_undefined(regra)) regra = global.regra_padrao;

	//            palavra_final = regra.modificar_palavra(nova_palavra);

	//            show_debug_message(palavra_final);

	//            item_data.palavra.visivel = true;

	//            item_data.pedido_atual = scr_pegar_pedido(global.fase_atual, 1, 2);
			
	//			var valor_total = 0;
	//	        for (var i = 0; i < array_length(item_data.pedido_atual); i++)
	//	        {
	//	            var item = item_data.pedido_atual[i];
	//	            valor_total += item.valor;

	//	            show_debug_message("Item: " + string(item.tipo) + " | valor: " + string(item.valor));
	//	        }

	//	        item_data.valor_pedido = valor_total;

	//	        show_debug_message("Total: " + string(valor_total));
			

	//            item_data.balao_pedido.visivel = true;
	//            item_data.pedido.visivel = true;
	//        }
		
	//		var dec_por_frame = 0.1; // quanto paciência diminui por step
	//	    item_data.paciencia = max(item_data.paciencia - dec_por_frame, 0);

	//	    // Opcional: se acabar a paciência, NPC vai embora
	//	    if (item_data.paciencia <= 0)
	//	    {
	//	        item_data.estado = ESTADO_NPC.SAINDO;
	//	    }
	    }
	    break;


	//    // 🔵 3. Indo pra caixa
	//    case ESTADO_NPC.INDO_CAIXA:
	//    {
	//		item_data.palavra.visivel = false
	//        var p = item_data.parada_caixa;

	//        if (p != noone && instance_exists(p))
	//        {
	//            var dx = p.parada_x;
	//            var dy = p.parada_y;

	//            var dist = point_distance(x, y, dx, dy);

	//            if (dist > 4)
	//            {
	//                mp_potential_step(dx, dy, item_data.velocidade, false);
	//            }
	//            else
	//            {
	//                x = dx;
	//                y = dy;

	//                speed = 0;
	//                hspeed = 0;
	//                vspeed = 0;

	//                item_data.estado = ESTADO_NPC.PAGANDO;

	//                p.disponivel = true;
	//                p.npcAtual = noone;

	//                show_debug_message("NPC chegou na caixa");
	//            }
	//        }
	//    }
	//    break;


	//    // 🟣 4. Pagando
	//    case ESTADO_NPC.PAGANDO:
	//    {
	//        item_data.balao_pedido.visivel = true;
	//        item_data.palavra.visivel = true;
	//        item_data.pedido.visivel = true;
	//    }
	//    break;
	
		// 🟠 Saindo
	    case ESTADO_NPC.SAINDO:
		{
	//		item_data.pedido_atual = []
	//		item_data.balao_pedido.visivel = false
	//		item_data.palavra.visivel = false
	//		item_data.pedido.visivel = false
		
		    // Direção de saída: do ponto atual para a entrada
		    //var dx = entrada_x;
		    //var dy = entrada_y;
		    var dx = 507;
		    var dy = 769;

		    var dist = point_distance(x, y, dx, dy);

		    if (dist > 4)
		    {
		        // movimenta o NPC em direção à entrada
		        mp_potential_step(dx, dy, velocidade, false);
		    }
		    else
		    {
		        // chegou no ponto de saída → destruir
		        instance_destroy();
		    }
		}
		break;
	}
}

// reação apenas
if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.adicionar_alvo(id);
    }
    completo = false;
}


function verificar_pedido_inventario()
{
    var desbloqueia = false;

    for (var i = 0; i < array_length(parada.pedido.itens); i++)
    {
        var item_pedido = parada.pedido.itens[i];

        for (var j = 0; j < ds_list_size(global.inventario); j++)
        {
            if (global.inventario[| j].sprite == item_pedido.sprite)
            {
                desbloqueia = true;
                break;
            }
        }

        if (desbloqueia) break;
    }

    parada.palavra.bloqueada = !desbloqueia;
}