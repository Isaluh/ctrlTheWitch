if (ds_list_size(alvos_lista) > 0)
{
    var alvo_atual = alvos_lista[| 0]; // pega o primeiro elemento da ds_list

    if (instance_exists(alvo_atual))
    {
		var alvo_x;
	    var alvo_y;

	    // Se for NPC, usa a parada
	    if (alvo_atual.item_data.tipo == TIPO_INTERACAO.NPC)
	    {
	        if (instance_exists(alvo_atual.item_data.parada))
	        {
	            alvo_x = alvo_atual.item_data.parada.x;
	            alvo_y = alvo_atual.item_data.parada.y;
	        }
	        else
	        {
	            // fallback (caso não tenha parada)
	            alvo_x = alvo_atual.x;
	            alvo_y = alvo_atual.y;
	        }
	    }
       else
	    {
	        // Item continua como antes
	        alvo_x = alvo_atual.item_x;
	        alvo_y = alvo_atual.item_y;
	    }

	    var dist = point_distance(x, y, alvo_x, alvo_y);

	    if (dist > alvo_atual.area_aprox)
	    {
	        mp_potential_step(
	            alvo_x,
	            alvo_y,
	            velocidade,
	            false
	        );
	    }
        else
        {
            // Chegou no alvo, adiciona ao inventário se ainda não tiver
			//abrir minigame -> se sucesso, adiciona ao inventario ou faz outra coisa
			if(alvo_atual.item_data.tipo == TIPO_INTERACAO.ITEM){
				if(alvo_atual.item_data.minigame_tipo != ""){
					show_debug_message("com minigame")
					//se erro -> tira da lista e exit;
					exit;
				}
			}
			
			
            // Se for NPC → entrega itens
			if (alvo_atual.item_data.tipo == TIPO_INTERACAO.NPC)
			{
				var estado_npc = alvo_atual.item_data.estado;
				var pedido = alvo_atual.item_data.pedido_atual;

				// percorre o pedido do NPC
				for (var i = array_length(pedido) - 1; i >= 0; i--)
				{
				    var item_pedido = pedido[i];

				    // procura no inventário
				    for (var j = ds_list_size(global.inventario) - 1; j >= 0; j--)
				    {
				        var item_inv = global.inventario[| j];

				        if (item_inv.sprite == item_pedido)
				        {
				            // remove do inventário
				            ds_list_delete(global.inventario, j);

				            // remove do pedido
				            array_delete(pedido, i, 1);

				            break;
				        }
				    }
				}

				// atualiza o pedido no NPC
				alvo_atual.item_data.pedido_atual = pedido;
				if (array_length(pedido) == 0)
				{
				    show_debug_message("pedido completo");

				    // esconde UI do pedido
				    alvo_atual.item_data.pedido.visivel = false;
				    alvo_atual.item_data.balao_pedido.visivel = false;
					
					alvo_atual.item_data.palavra.visivel = false;
					

				    var total_caixas = instance_number(obj_parada_caixa);
				    var parada_vazia = noone;
				    for (var i = 0; i < total_caixas; i++)
				    {
				        var caixa = instance_find(obj_parada_caixa, i);
				        if (caixa.disponivel)
				        {
				            parada_vazia = caixa;
				            parada_vazia.disponivel = false;
				            parada_vazia.npcAtual = alvo_atual;
				            break;
				        }
				    }

				    if (parada_vazia != noone)
				    {
				        alvo_atual.item_data.parada_caixa = parada_vazia;
				    }

				    // 4️⃣ Mudar estado do NPC
					show_debug_message(alvo_atual);
					show_debug_message(id); // dentro do NPC
				    alvo_atual.item_data.estado = ESTADO_NPC.INDO_CAIXA;
					show_debug_message(alvo_atual.item_data.sprite)
					show_debug_message(alvo_atual.item_data.estado)
				}

				show_debug_message("entregou itens pro NPC");
			}
			else
			{
				// comportamento normal (item → inventário)
				ds_list_add(global.inventario, alvo_atual.item_data);
			}
			
			with(obj_interacao){
				if(item_data.tipo == TIPO_INTERACAO.NPC && item_data.pedido.visivel == true){
					show_debug_message(string(item_data.sprite))
					show_debug_message("indo pra interacao")
					verificar_pedido_inventario()
				}
			}

            // Remove da lista de alvos
            ds_list_delete(alvos_lista, 0);
        }
    }
    else
    {
        // Se o alvo não existir mais, remove da lista para evitar travar
        ds_list_delete(alvos_lista, 0);
    }
}
else
{
    speed = 0;
}

// adicionar alvo
function adicionar_alvo(novo_alvo)
{
	show_debug_message("adicionando alvo")
	show_debug_message(object_get_name(novo_alvo.object_index));
    ds_list_add(alvos_lista, novo_alvo);
}