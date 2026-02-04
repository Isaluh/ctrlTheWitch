


if (ds_list_size(alvos_lista) > 0)
{
	for (var i = 0; i < ds_list_size(alvos_lista); i++)
	{
	    //show_debug_message(alvos_lista[| i]);
	}
    var alvo_atual = alvos_lista[| 0]; // pega o primeiro elemento da ds_list

	//show_debug_message(alvo_atual)
    //if (instance_exists(alvo_atual))
    //{
    //    var dist = point_distance(x, y, alvo_atual.item_x, alvo_atual.item_y);

    //    if (dist > alvo_atual.area_aprox)
    //    {
    //        mp_potential_step(
    //            alvo_atual.item_x,
    //            alvo_atual.item_y,
    //            velocidade,
    //            false
    //        );
    //    }
    //    else
    //    {
    //        // Chegou no alvo, adiciona ao inventário se ainda não tiver
    //        if (ds_list_find_index(global.inventario, alvo_atual.item_data) == -1)
    //        {
    //            ds_list_add(global.inventario, alvo_atual.item_data);
    //        }

    //        // Remove da lista de alvos
    //        ds_list_delete(alvos_lista, 0);
    //    }
    //}
    //else
    //{
    //    // Se o alvo não existir mais, remove da lista para evitar travar
    //    ds_list_delete(alvos_lista, 0);
    //}
}
//else
//{
//    speed = 0;
//}

// --- FUNÇÃO PARA ADICIONAR ALVO ---
function adicionar_alvo(novo_alvo)
{
	//show_debug_message("adicionando alvo")
	//show_debug_message(novo_alvo)
    ds_list_add(alvos_lista, novo_alvo);
}