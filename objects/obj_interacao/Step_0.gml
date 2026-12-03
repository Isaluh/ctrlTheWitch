if(global.estado_atual_jogo != ESTADO_JOGO.MENU && global.estado_atual_jogo != ESTADO_JOGO.MENU_FASES && global.estado_atual_jogo != ESTADO_JOGO.MENU_AJUSTES && variante != TIPO_NPC.MORCEGO){
	if(tipo_interacao == TIPO_INTERACAO.ITEM){
		depth = -(y + (sprite_get_height(sprite_index) * abs(image_yscale)) * 0.5 + tamanho_sobreposicao_bancada);
	}else{
		depth = -y;
	}
}

if(tipo_interacao == TIPO_INTERACAO.NPC && global.estado_atual_jogo == ESTADO_JOGO.FASE && variante != TIPO_NPC.MORCEGO){
	switch(estado)
	{
	    // 🟡 1. Indo até a parada inicial
	    case ESTADO_NPC.INDO_PARADA:
	    {
	        var p = parada;

	        if (p != noone && instance_exists(p))
	        {
	           if (seguindo && path_index == -1)
			    {
					//show_debug_message("npc chegou na parada ")
			        speed = 0;
			        hspeed = 0;
			        vspeed = 0;
			        seguindo = false;
			        estado = ESTADO_NPC.ESPERANDO_PEDIDO;
			    }
			    else if (!seguindo)
			    {
			        //show_debug_message("encontrando caminho")
			        obj_path_controller.ir_para(id, p, false);
			    }
	        }
	    }
	    break;

	    // 🟢 2. Esperando pedido
	    case ESTADO_NPC.ESPERANDO_PEDIDO:
	    {
			if(valor == 0){
				var valor_total = 0;
				var par = noone
				if(!parada.ehAssento){
					par = parada
				}
				else if(parada.ehAssento){
					par = parada.paradaPai
				}
			
			    for (var i = 0; i < array_length(par.pedido.itens); i++)
			    {
			        var item = par.pedido.itens[i];
			        valor_total += item.valor;

			        //show_debug_message("Item: " + string(item.sprite) + " | valor: " + string(item.valor));
			    }

			    valor = valor_total;

			    //show_debug_message("Total: " + string(valor_total));
			}
			
			var dec_por_frame = 0.1;
		    tempo.correndo = max(tempo.correndo - dec_por_frame, 0);

		    // Opcional: se acabar a paciência, NPC vai embora
		    if (tempo.correndo <= 0)
		    {
				obj_digitacao_controller.limpar_digitacao()
		        estado = ESTADO_NPC.SAINDO;
		    }
		
	    }
	    break;
	    // 🔵 3. Indo pra caixa
		case ESTADO_NPC.INDO_CAIXA:
		{
		    var p = parada;

		    if (p != noone && instance_exists(p))
		    {
		        // =========================
		        // POSIÇÃO ÚNICA NO CAIXA
		        // =========================

		        var offset_x = 0;
		        var offset_y = 0;

		        with (obj_parada_caixa)
		        {
		            var indice = ds_list_size(npcs_chegos);

		            var espacamento = 25;

		            offset_x = ceil(indice / 2) * espacamento;

		            // alterna esquerda/direita
		            if (indice mod 2 == 0)
		            {
		                offset_x *= -1;
		            }

		            offset_y = random_range(-4, 4);
		        }

		        var alvo_x = p.area_x + offset_x;
		        var alvo_y = p.area_y + offset_y;

		        var dist = point_distance(x, y, alvo_x, alvo_y);

		        // =========================
		        // CHEGOU NO CAIXA
		        // =========================

		        if (seguindo && (path_index == -1 || dist <= p.area_aprox))
		        {
		            path_end();

		            speed = 0;
		            hspeed = 0;
		            vspeed = 0;

		            seguindo = false;

		            tempo.correndo = tempo.max;

		            estado = ESTADO_NPC.PAGANDO;

		            //show_debug_message("NPC chegou na caixa");

		            with (obj_parada_caixa)
		            {
		                // adiciona nos NPCs que chegaram
		                ds_list_add(npcs_chegos, other.id);

		                // remove da fila de indo pro caixa
		                var pos = ds_list_find_index(npcs, other.id);

		                if (pos != -1)
		                {
		                    ds_list_delete(npcs, pos);
		                }
		            }
		        }

		        // =========================
		        // AINDA INDO
		        // =========================

		        else if (!seguindo)
				{
					path_end();

					var grid = obj_path_controller.grid;

					mp_grid_clear_all(grid);
					mp_grid_add_instances(grid, obj_colisao, false);

					// Posição inicial na grid
					var sx = x div 16;
					var sy = y div 16;

					// Posição final na grid
					var ex = alvo_x div 16;
					var ey = alvo_y div 16;

					// Libera região próxima ao NPC
					for (var xx = -2; xx <= 2; xx++)
					{
						for (var yy = -2; yy <= 2; yy++)
						{
						    mp_grid_clear_cell(grid, sx + xx, sy + yy);
						}
					}

					// Libera região próxima ao destino
					for (var xx = -2; xx <= 2; xx++)
					{
						for (var yy = -2; yy <= 2; yy++)
						{
						    mp_grid_clear_cell(grid, ex + xx, ey + yy);
						}
					}

					var encontrou = mp_grid_path(
						grid,
						caminho,
						x,
						y,
						alvo_x,
						alvo_y,
						true
					);

					if (encontrou)
					{
						path_start(caminho, velocidade, path_action_stop, true);
						seguindo = true;
					}
					else
					{
						seguindo = false;
						speed = 0;

						show_debug_message("FALHA AO ENCONTRAR CAMINHO PARA O CAIXA!");
					}
				}
			}
		}
		break;


	    // 🟣 4. Pagando
	    case ESTADO_NPC.PAGANDO:
	    {
			// balao de npc ja é com "pedido" pagamento
	        balao.visivel = true;
			
			var dec_por_frame = 0.1;
		    tempo.correndo = max(tempo.correndo - dec_por_frame, 0);

		    // Opcional: se acabar a paciência, NPC vai embora
		    if (tempo.correndo <= 0)
		    {
		        estado = ESTADO_NPC.SAINDO;
		    }
	    }
	    break;
	
		// 🟠 Saindo
	    case ESTADO_NPC.SAINDO:
		{
			balao.visivel = false;
    
			var p = { area_x: spawn_x, area_y: spawn_y - 9, area_aprox: 8 };
    
			if (seguindo && path_index == -1)
			{
			    path_end();
			    speed = 0;
			    hspeed = 0;
			    vspeed = 0;
			    instance_destroy();
			}
			else if (!seguindo)
			{
			    obj_path_controller.ir_para(id, p, false);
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
	if(tipo_interacao != TIPO_INTERACAO.NPC) exit
	if(estado != ESTADO_NPC.ESPERANDO_PEDIDO) exit
	if(parada == noone) exit
	
	var p = noone
	if(!parada.ehAssento){
		p = parada
	}
	else if(parada.ehAssento){
		p = parada.paradaPai
	}
	
	//show_debug_message("verificando pedidos")
    var desbloqueia = false;
	var eh_entregador = (variante == TIPO_NPC.HUMANO_ENTREGADOR);

    if (eh_entregador)
    {
        // Procura SACOS no inventário
        for (var j = 0; j < ds_list_size(global.inventario); j++)
        {
            var item_inv =
                global.inventario[| j];

            // Item solto não serve para entregador
            if (item_inv.object_index != obj_saco)
                continue;

            var itens_saco = item_inv.itens_no_saco;

            var qtd_saco = array_length(itens_saco);

            // Saco vazio não serve
            if (qtd_saco <= 0)
                continue;

            // Verificar se TODOS os itens do saco pertencem ao pedido
            var saco_valido = true;

            for (var k = 0; k < qtd_saco; k++)
            {
                var item_saco = itens_saco[k];
                var pertence_pedido = false;

                // Procura o item do saco no pedido
                for (var i = 0; i < array_length(p.pedido.itens); i++)
                {
                    var item_pedido =
                        p.pedido.itens[i];

                    if (item_pedido.sprite == item_saco.sprite)
                    {
                        pertence_pedido = true;
                        break;
                    }
                }

                // Tem item no saco que não foi pedido
                if (!pertence_pedido)
                {
                    saco_valido = false;
                    break;
                }
            }

            // Encontrou um saco que pode ser entregue
            if (saco_valido)
            {
                desbloqueia = true;
                break;
            }
        }
    }
	else {
        for (var i = 0; i < array_length(p.pedido.itens); i++)
        {
            var item_pedido =
                p.pedido.itens[i];

            for (var j = 0; j < ds_list_size(global.inventario); j++)
            {
                var item_inv =
                    global.inventario[| j];

                if (item_inv.sprite == item_pedido.sprite)
                {
                    desbloqueia = true;
                    break;
                }
            }


            if (desbloqueia)
                break;
        }
    }

    p.palavra.bloqueada =
        !desbloqueia;
}