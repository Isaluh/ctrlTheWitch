function ir_para(_obj, _alvo)
{
    var inst = _obj;

    // salva alvo atual
    alvo = _alvo;

    mp_grid_clear_all(grid);
    mp_grid_add_instances(grid, obj_colisao, false);

    path_clear_points(caminho);

    var start_x = inst.x;
    var start_y = inst.y;

    var end_x = alvo.area_x;
    var end_y = alvo.area_y;

    // aproximação
    var dir = point_direction(start_x, start_y, end_x, end_y);

    var dist_aprox = inst.area_aprox + alvo.area_aprox;

	end_x -= lengthdir_x(dist_aprox, dir);
	end_y -= lengthdir_y(dist_aprox, dir);

    // libera célula inicial
    mp_grid_clear_cell(grid, start_x div 16, start_y div 16);

    var ok = mp_grid_path(
        grid,
        caminho,
        start_x,
        start_y,
        end_x,
        end_y,
        true
    );

    show_debug_message("OK PATH: " + string(ok));

    if (ok)
    {
        seguindo = true;

        with (inst)
        {
            path_start(other.caminho, velocidade, path_action_stop, false);
        }
    }
    else
    {
        alvo = noone;
        seguindo = false;
    }
}

if (seguindo && alvo != noone)
{
    var dist = point_distance(
        obj_player.x,
        obj_player.y,
        alvo.area_x,
        alvo.area_y
    );

    if (dist <= (obj_player.area_aprox + alvo.area_aprox))
    {
        show_debug_message("chegou");

        with (obj_player)
        {
            path_end();
        }

        seguindo = false;
        alvo = noone;
    }
}