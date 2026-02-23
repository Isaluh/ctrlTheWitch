if (ds_list_size(alvos_lista) > 0)
{
    var alvo_atual = alvos_lista[| 0]; // pega o primeiro elemento da ds_list

    if (instance_exists(alvo_atual))
    {
        var dist = point_distance(x, y, alvo_atual.item_x, alvo_atual.item_y);

        if (dist > alvo_atual.area_aprox)
        {
            mp_potential_step(
                alvo_atual.item_x,
                alvo_atual.item_y,
                velocidade,
                false
            );
        }
        else
        {
            // Chegou no alvo, adiciona ao inventário se ainda não tiver
			//abrir minigame -> se sucesso, adiciona ao inventario ou faz outra coisa
			if(alvo_atual.item_data.minigame_tipo != ""){
				show_debug_message("com minigame")
				//se erro -> tira da lista e exit;
				exit;
			}
			
            ds_list_add(global.inventario, alvo_atual.item_data);
			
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