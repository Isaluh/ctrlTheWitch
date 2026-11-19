if(global.estado_atual_jogo != ESTADO_JOGO.MENU && global.estado_atual_jogo != ESTADO_JOGO.MENU_FASES && global.estado_atual_jogo != ESTADO_JOGO.MENU_AJUSTES){
	depth = -y;
}

if (global.estado_atual_jogo == ESTADO_JOGO.FASE)
{
    if (tempo_gorjeta > 0)
    {
        tempo_gorjeta--;

        //show_debug_message("TEMPO GORJETA: " + string(tempo_gorjeta));
    }
    else
    {
        sorteio = 0;
    }
}

if(global.estado_atual_jogo == ESTADO_JOGO.FASE){
	
	// Marca todos os alvos que estão na fila
	for (var i = 0; i < ds_list_size(alvos_lista); i++)
	{
	    var alvo = alvos_lista[| i];

	    if (instance_exists(alvo))
	    {
	        alvo.em_fila = true;
	    }
	}

	if (ds_list_size(alvos_lista) > 0)
	{
		path_speed = velocidade;
		
	    var alvo_atual = alvos_lista[| 0]; // pega o primeiro elemento da ds_list

		if (instance_exists(alvo_atual))
	    {
	   
		   // resolve parada pai
		    if (alvo_atual.object_index == obj_parada && alvo_atual.paradaPai != noone)
		    {
		        alvo_atual = alvo_atual.paradaPai;
		    }

		    var alvo_x = alvo_atual.area_x;
		    var alvo_y = alvo_atual.area_y;

		    var dist = point_distance(x, y, alvo_x, alvo_y);

		     //===============================
		     //🚶 IR ATÉ O ALVO (PATH CONTROLLER)
		     //===============================
		    if (dist > (area_aprox + alvo_atual.area_aprox))
		    {
				if (!seguindo)
				{
					if(variable_struct_exists(alvo_atual, "tipo_interacao") && alvo_atual.tipo_interacao = TIPO_INTERACAO.ITEM){
						obj_path_controller.ir_para(self, alvo_atual, true); 
					}
					else{
						obj_path_controller.ir_para(self, alvo_atual, false); 
					}
				}

		        exit; // importante pra não executar lógica de chegada antes da hora
		    }
	      else
	        {
				path_end();
	            speed = 0;
				seguindo = false;
				alvo_atual.em_fila = false
			
	            // Se for NPC → entrega itens
				if (alvo_atual.object_index == obj_parada)
				{
					//show_debug_message("sim entra na parada")
					if (alvo_atual.npcAtual == noone)
					{
						if (array_length(alvo_atual.subParadas) > 0)
						{
						    var sub = alvo_atual.subParadas[0];

						    if (instance_exists(sub) && sub.npcAtual != noone)
						    {
						        alvo_atual = sub.npcAtual;
						    }
						    else
						    {
								ds_list_delete(alvos_lista, 0);
						        exit;
						    }
						}
						else
						{
							ds_list_delete(alvos_lista, 0);
						    exit;
						}
					}
					else{
						alvo_atual = alvo_atual.npcAtual
					}
				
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
						var eh_entregador = (alvo_atual.variante == TIPO_NPC.HUMANO_ENTREGADOR);
						if (eh_entregador)
					    {
					        // Percorre os slots do inventário
					        for (var j = 0; j < ds_list_size(global.inventario); j++)
					        {
					            var item_inv = global.inventario[| j];

					            // Só nos interessam sacos
					            if (item_inv.object_index != obj_saco)
					                continue;

					            var itens_saco = item_inv.itens_no_saco;
					            var qtd_saco = array_length(itens_saco);

					            if (qtd_saco <= 0)
					                continue;

					            // Verificar se TODOS os itens do saco pertencem ao pedido
					            var saco_valido = true;

					            for (var k = 0; k < qtd_saco; k++)
					            {
					                var item_saco = itens_saco[k];
					                var item_pertence_pedido = false;

					                // Procura esse item dentro do pedido
					                for (var i = 0; i < array_length(p); i++)
					                {
					                    if (p[i].sprite == item_saco.sprite)
					                    {
					                        item_pertence_pedido = true;
					                        break;
					                    }
					                }

					                // Tem item dentro do saco que não foi pedido
					                if (!item_pertence_pedido)
					                {
					                    saco_valido = false;
					                    break;
					                }
					            }

					            // Esse saco tem algum item que não pertence ao pedido → pula para o próximo saco
					            if (!saco_valido)
					                continue;

					            // O saco é válido!
					            // Agora removemos do pedido os itens que estavam dentro desse saco.
					            for (var k = qtd_saco - 1; k >= 0; k--)
					            {
					                var item_saco = itens_saco[k];
									
					                // Procura esse item no pedido
					                for (var i = array_length(p) - 1; i >= 0; i--)
					                {
					                    if (p[i].sprite == item_saco.sprite)
					                    {
					                        array_delete(p, i, 1);
					                        break;
					                    }
					                }
					            }

								if(array_length(p) == 1 && p[0].sprite == spr_saco){
									array_delete(p, 0, 1);
								}
							
					            ds_list_delete(
					                global.inventario,
					                j
					            );
								
					            break;
					        }
					    }
						else {
		                    // percorre o pedido do NPC
		                    for (var i = array_length(p) - 1; i >= 0; i--)
		                    {
		                        var item_pedido = p[i];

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
						}

	                    alvo_atual.parada.pedido.itens = p;

						if (array_length(p) == 0)
						{
						    //show_debug_message("pedido completo");

						    // Se for mesa, os outros NPCs começam a sair
						    if (alvo_atual.parada.ehAssento)
						    {
						        var mesa = alvo_atual.parada.paradaPai;

						        if (instance_exists(mesa))
						        {
						            for (var i = 0; i < array_length(mesa.subParadas); i++)
						            {
						                var assento = mesa.subParadas[i];

						                if (!instance_exists(assento))
						                    continue;

						                var outro_npc = assento.npcAtual;

						                if (outro_npc == noone || !instance_exists(outro_npc))
						                    continue;

						                // Não altera o NPC que acabou de receber o pedido
						                if (outro_npc == alvo_atual)
						                    continue;

						                if (outro_npc.estado == ESTADO_NPC.ESPERANDO_PEDIDO)
						                {
											outro_npc.parada = noone
						                    outro_npc.estado = ESTADO_NPC.SAINDO;
						                    outro_npc.tempo.correndo = 0;

						                    //show_debug_message("Outro NPC da mesa vai embora");
						                }
						            }
						        }
						    }

						    var caixa = instance_find(obj_parada_caixa, 0);

						    if (caixa != noone)
						    {
						        ds_list_add(caixa.npcs, alvo_atual);
						        alvo_atual.parada = caixa;
						    }

						    alvo_atual.estado = ESTADO_NPC.INDO_CAIXA;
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

	                    //show_debug_message("entregou itens pro NPC");
	                }          
	            }
				else
				{
					/// =========================
	                /// 🟢 PAGANDO
	                /// =========================
	                if (alvo_atual.variante == TIPO_ITEM.CAIXA)
					{
						with (obj_parada_caixa)
					        {
					            var total = ds_list_size(npcs_chegos);

					                // Loop em todos NPCs da lista
					                for (var i = 0; i < total; i++)
					                {
					                    var npc = npcs_chegos[| i];

					                    if (instance_exists(npc))
					                    {
					                        var valor = npc.valor;
											
											if (global.gorjeta)
											{
												other.sorteio = choose(3, 5, 10, 15);
												//show_debug_message("SORTEADO: " + string(other.sorteio))
												other.tempo_gorjeta = 30;
												//show_debug_message("TEMPO GORJETA: " + string(other.tempo_gorjeta))
												//show_debug_message("VALOR ANTES: " + string(valor))
												valor += other.sorteio; 
												//show_debug_message("VALOR DEPOIS: " + string(valor))
												scr_tocar_sfx(snd_gorjeta)
											}

					                        // Soma no mana da fase
					                        global.estado_fase.mana_pego += valor;

					                        // Debug
					                        //show_debug_message("NPC pagou: " + string(valor));

					                        // Zera valor
					                        npc.valor = 0;
											npc.balao.visivel = false

					                        // Muda estado
					                        npc.estado = ESTADO_NPC.SAINDO;
					                    }
					                }

					                // Limpa a lista da caixa
					                ds_list_clear(npcs_chegos);
					        }
					   //show_debug_message("Mana total: " + string(global.estado_fase.mana_pego));
					}
					else{
						
						// Chegou no alvo, adiciona ao inventário se ainda não tiver
						//abrir minigame -> se sucesso, adiciona ao inventario ou faz outra coisa
						if(alvo_atual.tipo_interacao == TIPO_INTERACAO.ITEM){
							if(alvo_atual.minigame != noone){
								//show_debug_message(alvo_atual)
								alvo_pro_sucesso = alvo_atual
								switch(alvo_atual.minigame){
									case MINIGAME_TIPO.AMULETO:
										with(obj_amuleto){fazer_acao()}
									break
									case MINIGAME_TIPO.VARINHA:
										with(obj_varinha){fazer_acao()}
									break
									case MINIGAME_TIPO.FEITICO:
										with(obj_feitico){fazer_acao()}
									break
									case MINIGAME_TIPO.POCAO:
										with(obj_pocao){fazer_acao(alvo_atual)}
									break
								}
							}else if(alvo_atual.tempo.max != 0 && alvo_atual.minigame == noone){
								
								//itens extras
								switch(alvo_atual.variante){
									case TIPO_EXTRA_ITEM.SACO:
										var _saco = alvo_atual;

										if (_saco.possivel_pegar)
										{
										    if (ds_list_size(global.inventario) < global.slots)
										    {
										        // Copia os itens do saco
										        var _conteudo = array_create(
										            array_length(_saco.itens_no_saco)
										        );

										        array_copy(
										            _conteudo,
										            0,
										            _saco.itens_no_saco,
										            0,
										            array_length(_saco.itens_no_saco)
										        );

										        // Cria um pacote independente
										        var _pacote = {
												    object_index: obj_saco,
												    sprite: _saco.sprite,
												    variante: _saco.variante,
												    tipo_interacao: _saco.tipo_interacao,
												    valor: _saco.valor,
												    itens_no_saco: _conteudo
												};

										        // Adiciona a cópia ao inventário
										        ds_list_add(global.inventario, _pacote);

										        // Limpa o saco da room para a próxima utilização
										        _saco.itens_no_saco = [];
										        _saco.possivel_pegar = false;
										    }
										}
										else
										{
										    _saco.fazer_acao();
										}
									break
									case TIPO_EXTRA_ITEM.CALDEIRAO:
										if(obj_caldeirao.possivel_pegar){
											// comportamento normal (item → inventário)
											if(ds_list_size(global.inventario) < global.slots){
												ds_list_add(global.inventario, obj_caldeirao.inst_alvo);
											}
											
											obj_caldeirao.inst_alvo = noone
											obj_caldeirao.possivel_pegar = false
										}
									break
								}
							}else{
								// comportamento normal (item → inventário)
								if(ds_list_size(global.inventario) < global.slots){
									ds_list_add(global.inventario, alvo_atual);
								}
							}
						}
						
					}
				
				}

	            // Remove da lista de alvos
	            ds_list_delete(alvos_lista, 0);
				with(obj_interacao){
					verificar_pedido_inventario()
				}
	        }
	    }
	    else
	    {
			//show_debug_message("saiu da lista")
	        // Se o alvo não existir mais, remove da lista para evitar travar
	        ds_list_delete(alvos_lista, 0);
	    }
	}
	else
	{
	    speed = 0;
	}
}

// ===============================
// adicionar alvo
// ===============================
function adicionar_alvo(novo_alvo)
{
    //show_debug_message("adicionando alvo: " + object_get_name(novo_alvo.object_index));
    ds_list_add(alvos_lista, novo_alvo);
}

if (global.estado_atual_jogo == ESTADO_JOGO.PAUSE || global.estado_atual_jogo == ESTADO_JOGO.MINIGAME)
{
    path_speed = 0;
}

function item_pegar_sucesso(){
	if(ds_list_size(global.inventario) < global.slots){
		ds_list_add(global.inventario, alvo_pro_sucesso);
	}
	
	with(obj_interacao){
		verificar_pedido_inventario()
	}
}