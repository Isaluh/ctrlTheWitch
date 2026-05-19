//if (ds_list_size(alvos_lista) > 0)
//{
//    var alvo_atual = alvos_lista[| 0]; // pega o primeiro elemento da ds_list

//    if (instance_exists(alvo_atual))
//    {
//		var alvo_x;
//	    var alvo_y;
	   
//	   if (alvo_atual.object_index == obj_parada && alvo_atual.paradaPai != noone)
//		{
//			alvo_atual = alvo_atual.paradaPai;
//		}

//		alvo_x = alvo_atual.area_x;
//		alvo_y = alvo_atual.area_y;

//	    var dist = point_distance(x, y, alvo_x, alvo_y);

//	    if (dist > alvo_atual.area_aprox)
//	    {
//	        mp_potential_step(
//	            alvo_x,
//	            alvo_y,
//	            velocidade,
//	            false
//	        );
//	    }
//        else
//        {
//            // Chegou no alvo, adiciona ao inventário se ainda não tiver
//			//abrir minigame -> se sucesso, adiciona ao inventario ou faz outra coisa
//			//if(alvo_atual.tipo_interacao == TIPO_INTERACAO.ITEM){
//			//	if(alvo_atual.item_data.minigame_tipo != ""){
//			//		show_debug_message("com minigame")
//			//		//se erro -> tira da lista e exit;
//			//		exit;
//			//	}
//			//}
			
			
//            // Se for NPC → entrega itens
//			if (alvo_atual.object_index == obj_parada)
//			{
//				if(alvo_atual.npcAtual == noone) exit
//				alvo_atual = alvo_atual.npcAtual
				
//				var estado_npc = alvo_atual.estado;
//				var p = alvo_atual.parada.pedido.itens;
//				if(alvo_atual.parada.ehAssento){
//					p = alvo_atual.parada.paradaPai.pedido.itens;
//				}

//                /// =========================
//                /// 🟡 ESPERANDO PEDIDO
//                /// =========================
//                if (estado_npc == ESTADO_NPC.ESPERANDO_PEDIDO)
//                {
//                    // percorre o pedido do NPC
//                    for (var i = array_length(p) - 1; i >= 0; i--)
//                    {
//                        var item_pedido = p[i];
//                        show_debug_message("qro ver")
//                        show_debug_message(item_pedido)
//                        show_debug_message(item_pedido.sprite)

//                        // procura no inventário
//                        for (var j = ds_list_size(global.inventario) - 1; j >= 0; j--)
//                        {
//                            var item_inv = global.inventario[| j];

//                            if (item_inv.sprite == item_pedido.sprite)
//                            {
//                                // remove do inventário
//                                ds_list_delete(global.inventario, j);

//                                // remove do pedido
//                                array_delete(p, i, 1);

//                                break;
//                            }
//                        }
//                    }

//                    alvo_atual.parada.pedido.itens = p;

//                    if (array_length(p) == 0)
//                    {
//                        show_debug_message("pedido completo");
						
//                        var caixa = instance_find(obj_parada_caixa, 0);

//						if (caixa != noone)
//						{
//							ds_list_add(caixa.npcs, alvo_atual);
//							alvo_atual.parada = caixa;
//						}

//						alvo_atual.estado = ESTADO_NPC.INDO_CAIXA;
//                    }
//					else{
//						if(alvo_atual.parada.ehAssento){
//							scr_devolver_palavra(alvo_atual.parada.paradaPai.palavra.original)
//							alvo_atual.parada.paradaPai.palavra.original = scr_pegar_palavra()
//							alvo_atual.parada.paradaPai.palavra.texto = alvo_atual.regra.modificar_palavra(alvo_atual.parada.paradaPai.palavra.original)
//						}
//						else{
//							scr_devolver_palavra(alvo_atual.parada.palavra.original)
//							alvo_atual.parada.palavra.original = scr_pegar_palavra()
//							alvo_atual.parada.palavra.texto = alvo_atual.regra.modificar_palavra(alvo_atual.parada.palavra.original)
//						}
//					}

//                    show_debug_message("entregou itens pro NPC");
//                }          
//            }
//			else
//			{
//				/// =========================
//                /// 🟢 PAGANDO
//                /// =========================
//                if (alvo_atual.variante == TIPO_ITEM.CAIXA)
//				{
//					with (obj_parada_caixa)
//				        {
//				            var total = ds_list_size(npcs);

//				                // Loop em todos NPCs da lista
//				                for (var i = 0; i < total; i++)
//				                {
//				                    var npc = npcs[| i];

//				                    if (instance_exists(npc))
//				                    {
//				                        var valor = npc.valor;

//				                        // Soma no mana da fase
//				                        global.estado_fase.mana_pego += valor;

//				                        // Debug
//				                        show_debug_message("NPC pagou: " + string(valor));

//				                        // Zera valor
//				                        npc.valor = 0;
//										npc.balao.visivel = false

//				                        // Muda estado
//				                        npc.estado = ESTADO_NPC.SAINDO;
//				                    }
//				                }

//				                // Limpa a lista da caixa
//				                ds_list_clear(npcs);
//				        }
//				   show_debug_message("Mana total: " + string(global.estado_fase.mana_pego));
//				}
//				else{
//					// comportamento normal (item → inventário)
//					if(ds_list_size(global.inventario) < global.slots){
//						ds_list_add(global.inventario, alvo_atual);
//					}
//					scr_devolver_palavra(alvo_atual.palavra.texto)
//					alvo_atual.palavra.texto = scr_pegar_palavra()
//				}
				
//			}
			
//			//with(obj_interacao){
//			//	if(tipo_interacao == TIPO_INTERACAO.NPC && parada.pedido.visivel == true){
//			//		show_debug_message(string(sprite))
//			//		show_debug_message("indo pra interacao")
//			//		verificar_pedido_inventario()
//			//	}
//			//}

//            // Remove da lista de alvos
//            ds_list_delete(alvos_lista, 0);
//			with(obj_interacao){
//				verificar_pedido_inventario()
//			}
//        }
//    }
//    else
//    {
//        // Se o alvo não existir mais, remove da lista para evitar travar
//        ds_list_delete(alvos_lista, 0);
//    }
//}
//else
//{
//    speed = 0;
//}

//// ===============================
//// adicionar alvo
//// ===============================
//function adicionar_alvo(novo_alvo)
//{
//    show_debug_message("adicionando alvo: " + object_get_name(novo_alvo.object_index));
//    ds_list_add(alvos_lista, novo_alvo);
//}

// ===============================
// STEP - PLAYER
// ===============================

if (ds_list_size(alvos_lista) > 0)
{
    var alvo_atual = alvos_lista[| 0];

    if (!instance_exists(alvo_atual))
    {
        ds_list_delete(alvos_lista, 0);
        exit;
    }

    // resolve parada pai
    if (alvo_atual.object_index == obj_parada && alvo_atual.paradaPai != noone)
    {
        alvo_atual = alvo_atual.paradaPai;
    }

    var alvo_x = alvo_atual.area_x;
    var alvo_y = alvo_atual.area_y;

    var dist = point_distance(x, y, alvo_x, alvo_y);

    // ===============================
    // 🚶 IR ATÉ O ALVO (PATH CONTROLLER)
    // ===============================
    if (dist > (area_aprox + alvo_atual.area_aprox))
    {
       with (obj_path_controller)
	    {
	        if (alvo != alvo_atual)
	        {
	            ir_para(obj_player, alvo_atual);
	        }
	    }

        exit; // importante pra não executar lógica de chegada antes da hora
    }

    // ===============================
    // 🎯 CHEGOU NO ALVO
    // ===============================

    if (alvo_atual.object_index == obj_parada)
    {
        if (alvo_atual.npcAtual == noone) exit;

        var npc = alvo_atual.npcAtual;

        var estado_npc = npc.estado;
        var p = npc.parada.pedido.itens;

        if (npc.parada.ehAssento)
        {
            p = npc.parada.paradaPai.pedido.itens;
        }

        // =========================
        // 🟡 ENTREGA PEDIDO
        // =========================
        if (estado_npc == ESTADO_NPC.ESPERANDO_PEDIDO)
        {
            for (var i = array_length(p) - 1; i >= 0; i--)
            {
                var item_pedido = p[i];

                for (var j = ds_list_size(global.inventario) - 1; j >= 0; j--)
                {
                    var item_inv = global.inventario[| j];

                    if (item_inv.sprite == item_pedido.sprite)
                    {
                        ds_list_delete(global.inventario, j);
                        array_delete(p, i, 1);
                        break;
                    }
                }
            }

            npc.parada.pedido.itens = p;

            if (array_length(p) == 0)
            {
                var caixa = instance_find(obj_parada_caixa, 0);

                if (caixa != noone)
                {
                    ds_list_add(caixa.npcs, npc);
                    npc.parada = caixa;
                }

                npc.estado = ESTADO_NPC.INDO_CAIXA;
            }
            else
            {
                if (npc.parada.ehAssento)
                {
                    scr_devolver_palavra(npc.parada.paradaPai.palavra.original);
                    npc.parada.paradaPai.palavra.original = scr_pegar_palavra();
                    npc.parada.paradaPai.palavra.texto =
                        npc.regra.modificar_palavra(npc.parada.paradaPai.palavra.original);
                }
                else
                {
                    scr_devolver_palavra(npc.parada.palavra.original);
                    npc.parada.palavra.original = scr_pegar_palavra();
                    npc.parada.palavra.texto =
                        npc.regra.modificar_palavra(npc.parada.palavra.original);
                }
            }
        }
    }
    else
    {
        // =========================
        // 🟢 ITEM / CAIXA / OUTROS
        // =========================

        if (alvo_atual.variante == TIPO_ITEM.CAIXA)
        {
            with (obj_parada_caixa)
            {
                var total = ds_list_size(npcs);

                for (var i = 0; i < total; i++)
                {
                    var npc = npcs[| i];

                    if (instance_exists(npc))
                    {
                        global.estado_fase.mana_pego += npc.valor;

                        npc.valor = 0;
                        npc.balao.visivel = false;
                        npc.estado = ESTADO_NPC.SAINDO;
                    }
                }

                ds_list_clear(npcs);
            }
        }
        else
        {
            if (ds_list_size(global.inventario) < global.slots)
            {
                ds_list_add(global.inventario, alvo_atual);
            }

            scr_devolver_palavra(alvo_atual.palavra.texto);
            alvo_atual.palavra.texto = scr_pegar_palavra();
        }
    }

    // ===============================
    // REMOVE ALVO ATUAL
    // ===============================
    ds_list_delete(alvos_lista, 0);

    with (obj_interacao)
    {
        verificar_pedido_inventario();
    }
}
else
{
    speed = 0;
}

// ===============================
// FUNÇÃO
// ===============================
function adicionar_alvo(novo_alvo)
{
    ds_list_add(alvos_lista, novo_alvo);
}