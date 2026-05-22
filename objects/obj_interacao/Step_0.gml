if(tipo_interacao == TIPO_INTERACAO.NPC && global.estado_atual_jogo == ESTADO_JOGO.FASE){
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
			        speed = 0;
			        hspeed = 0;
			        vspeed = 0;
			        seguindo = false;
			        estado = ESTADO_NPC.ESPERANDO_PEDIDO;
			        show_debug_message("aqui!!")
			    }
			    else if (!seguindo)
			    {
			        show_debug_message("entrou")
			        obj_path_controller.ir_para(id, p);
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

			        show_debug_message("Item: " + string(item.tipo) + " | valor: " + string(item.valor));
			    }

			    valor = valor_total;

			    show_debug_message("Total: " + string(valor_total));
			}
			
			var dec_por_frame = 0.1;
		    tempo.correndo = max(tempo.correndo - dec_por_frame, 0);

		    // Opcional: se acabar a paciência, NPC vai embora
		    if (tempo.correndo <= 0)
		    {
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
	            var dist = point_distance(x, y, p.area_x, p.area_y);
        
		        if (seguindo && (path_index == -1 || dist <= p.area_aprox))
		        {
		            path_end();
		            speed = 0;
		            hspeed = 0;
		            vspeed = 0;
		            seguindo = false;
		            tempo.correndo = tempo.max;
		            estado = ESTADO_NPC.PAGANDO;
		            show_debug_message("NPC chegou na caixa");
		        }
		        else if (!seguindo)
		        {
		            obj_path_controller.ir_para(id, p);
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
    
			var p = { area_x: 507, area_y: 769, area_aprox: 8 };
    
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
			    obj_path_controller.ir_para(id, p);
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
	
	show_debug_message("verificando pedidos")
    var desbloqueia = false;

    for (var i = 0; i < array_length(p.pedido.itens); i++)
    {
        var item_pedido = p.pedido.itens[i];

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

    p.palavra.bloqueada = !desbloqueia;
}