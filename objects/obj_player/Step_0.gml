if (ds_list_size(alvos_lista) > 0)
{
    var alvo_atual = alvos_lista[| 0]; // pega o primeiro elemento da ds_list

    if (instance_exists(alvo_atual))
    {
		var alvo_x;
	    var alvo_y;

	    // Se for NPC, usa a parada
	   // if (alvo_atual.tipo_interacao == TIPO_INTERACAO.NPC)
	   // {
		//	show_debug_message("é npc")
	   //     if (instance_exists(alvo_atual.parada))
	   //     {
	   //         alvo_x = alvo_atual.parada.x;
	   //         alvo_y = alvo_atual.parada.y;
	   //     }
	   //     else
	   //     {
	   //         // fallback (caso não tenha parada)
	   //         alvo_x = alvo_atual.x;
	   //         alvo_y = alvo_atual.y;
	   //     }
	   // }
       //else
	   // {
	   //     // Item continua como antes
	   //     alvo_x = alvo_atual.area_x;
	   //     alvo_y = alvo_atual.area_y;
	   // }
	   
	   if (alvo_atual.object_index == obj_parada && alvo_atual.paradaPai != noone)
		{
			alvo_atual = alvo_atual.paradaPai;
		}

		alvo_x = alvo_atual.area_x;
		alvo_y = alvo_atual.area_y;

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
			//if(alvo_atual.tipo_interacao == TIPO_INTERACAO.ITEM){
			//	if(alvo_atual.item_data.minigame_tipo != ""){
			//		show_debug_message("com minigame")
			//		//se erro -> tira da lista e exit;
			//		exit;
			//	}
			//}
			
			
            // Se for NPC → entrega itens
			if (alvo_atual.object_index == obj_parada)
			{
				if(alvo_atual.npcAtual == noone) exit
				alvo_atual = alvo_atual.npcAtual
				
				var estado_npc = alvo_atual.estado;
				var p = alvo_atual.parada.pedido.itens;
				if(alvo_atual.parada.ehAssento){
					p = alvo_atual.parada.paradaPai.pedido.itens;
				}

                /// =========================
                /// 🟡 ESPERANDO PEDIDO
                /// =========================
                if (estado_npc == ESTADO_NPC.ESPERANDO_PEDIDO)
                {
                    // percorre o pedido do NPC
                    for (var i = array_length(p) - 1; i >= 0; i--)
                    {
                        var item_pedido = p[i];
                        show_debug_message("qro ver")
                        show_debug_message(item_pedido)
                        show_debug_message(item_pedido.sprite)

                        // procura no inventário
                        for (var j = ds_list_size(global.inventario) - 1; j >= 0; j--)
                        {
                            var item_inv = global.inventario[| j];

                            if (item_inv.sprite == item_pedido.sprite)
                            {
                                // remove do inventário
                                ds_list_delete(global.inventario, j);

                                // remove do pedido
                                array_delete(p, i, 1);

                                break;
                            }
                        }
                    }

                    alvo_atual.parada.pedido.itens = p;

                    if (array_length(p) == 0)
                    {
                        show_debug_message("pedido completo");
						
                        //alvo_atual.parada.pedido.visivel = false;
                        //alvo_atual.item_data.balao_pedido.visivel = false;
                        //alvo_atual.item_data.palavra.visivel = false;

                        //var total_caixas = instance_number(obj_parada_caixa);
                        //var parada_vazia = noone;

                        //for (var i = 0; i < total_caixas; i++)
                        //{
                        //    var caixa = instance_find(obj_parada_caixa, i);

                        //    if (caixa.disponivel)
                        //    {
                        //        parada_vazia = caixa;
                        //        parada_vazia.disponivel = false;
                        //        parada_vazia.npcAtual = alvo_atual;
                        //        break;
                        //    }
                        //}

                        //if (parada_vazia != noone)
                        //{
                        //    alvo_atual.item_data.parada_caixa = parada_vazia;
                        //}

                        //alvo_atual.item_data.estado = ESTADO_NPC.INDO_CAIXA;
						alvo_atual.estado = ESTADO_NPC.SAINDO;
                    }
					else{
						if(alvo_atual.parada.ehAssento){
							scr_devolver_palavra(alvo_atual.parada.paradaPai.palavra.original)
							alvo_atual.parada.paradaPai.palavra.original = scr_pegar_palavra()
							alvo_atual.parada.paradaPai.palavra.texto = alvo_atual.regra.modificar_palavra(alvo_atual.parada.paradaPai.palavra.original)
						}
						else{
							scr_devolver_palavra(alvo_atual.parada.palavra.original)
							alvo_atual.parada.palavra.original = scr_pegar_palavra()
							alvo_atual.parada.palavra.texto = alvo_atual.regra.modificar_palavra(alvo_atual.parada.palavra.original)
						}
					}

                    show_debug_message("entregou itens pro NPC");
                }

                /// =========================
                /// 🟢 PAGANDO
                /// =========================
                else if (estado_npc == ESTADO_NPC.PAGANDO)
                {
                    //// 🔹 pega regra do NPC
				    //var regra = global.regras_npc[alvo_atual.tipo_npc];
				    //if (is_undefined(regra)) regra = global.regra_padrao;

				    //// 🔹 paciência percentual
				    //var perc_paciencia = alvo_atual.item_data.paciencia / alvo_atual.item_data.paciencia_max;

				    //// 🔹 porcentagem de pagamento do NPC
				    //var perc_pagamento = regra.dinheiro_mult; // ex: 0.5 = 50%

				    //// 🔹 valor final
				    //var valor_base = alvo_atual.item_data.valor_pedido;
				    //var valor_final = floor(valor_base * perc_pagamento * perc_paciencia);

				    //// 🔹 adiciona ao mana da fase
				    //if (!is_undefined(global.estado_fase))
				    //    global.estado_fase.mana_pego += valor_final;

				    //show_debug_message("Recebeu mana do NPC: " + string(valor_final));
				    //show_debug_message("Mana total da fase: " + string(global.estado_fase.mana_pego));

				    //// 🔹 atualizar pedido para mostrar apenas mana
				    //alvo_atual.item_data.pedido_atual = [
				    //    { tipo: noone, sprite: spr_mana, valor: valor_final }
				    //];

				    //// 🔹 guarda valor pago no NPC (para UI, se precisar)
				    //alvo_atual.item_data.valor_pedido = valor_final;

				    //// 🔹 libera a caixa
				    //if (instance_exists(alvo_atual.item_data.parada))
				    //{
				    //    alvo_atual.item_data.parada.disponivel = true;
				    //    alvo_atual.item_data.parada.npcAtual = noone;
				    //}

				    //// 🔹 muda estado do NPC para SAINDO
				    //alvo_atual.item_data.estado = ESTADO_NPC.SAINDO;
                }
            }
			else
			{
				// comportamento normal (item → inventário)
				ds_list_add(global.inventario, alvo_atual);
				scr_devolver_palavra(alvo_atual.palavra.texto)
				alvo_atual.palavra.texto = scr_pegar_palavra()
			}
			
			with(obj_interacao){
				if(tipo_interacao == TIPO_INTERACAO.NPC && parada.pedido.visivel == true){
					show_debug_message(string(sprite))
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

// ===============================
// adicionar alvo
// ===============================
function adicionar_alvo(novo_alvo)
{
    show_debug_message("adicionando alvo: " + object_get_name(novo_alvo.object_index));
    ds_list_add(alvos_lista, novo_alvo);
}