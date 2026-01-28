if (alvo_item != noone && instance_exists(alvo_item))
{
    var local_item = alvo_item; // salva referência segura

    // Pega a instância do controller
    var ctrl = instance_find(obj_path_controller, 0);
    if (!instance_exists(ctrl)) exit;
    if (!variable_instance_exists(ctrl, "grid")) exit;

    var grid = ctrl.grid;

    // Cria path se necessário
    if (path == -1)
    {
        path = path_add();
        var alvo_x = local_item.item_x;
        var alvo_y = local_item.item_y;

        var ok = mp_grid_path(grid, path, x, y, alvo_x, alvo_y, true);
        if (ok) path_start(path, velocidade, path_action_stop, false);
        else
        {
            path_delete(path);
            path = -1;
            alvo_item = noone;
        }
    }

    // Checa aproximação
    if (point_distance(x, y, local_item.item_x, local_item.item_y) <= 16)
    {
        path_end();
        path_delete(path);
        path = -1;

        if (instance_exists(local_item))
        {
            with (local_item) instance_destroy();
        }

        alvo_item = noone;
    }
}
