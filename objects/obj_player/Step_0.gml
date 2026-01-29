if (array_length(alvos_lista) > 0)
{
    var alvo_atual = alvos_lista[0];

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
            // Chegou no alvo, remove da lista
			if (ds_list_find_index(global.inventario, alvo_atual.item_data) == -1)
			{
				ds_list_add(global.inventario, alvo_atual.item_data);
			}

			array_delete(alvos_lista, 0, 1);
        }
    }
    else
    {
        // Se o alvo não existir mais, remove da lista para evitar travar
        array_delete(alvos_lista, 0, 1);
    }
}
else
{
    speed = 0; 
}

function adicionar_alvo(novo_alvo)
{
    array_push(alvos_lista, novo_alvo);
}



