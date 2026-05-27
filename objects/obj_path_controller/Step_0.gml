function ir_para(_inst, _alvo)
{
    var path = _inst.caminho;
    mp_grid_clear_all(grid);
    mp_grid_add_instances(grid, obj_colisao, false);
    
    // Clamp só se estiver fora do room
    var start_x = _inst.x;
    var start_y = _inst.y;
    if (start_x < 0 || start_x > room_width || start_y < 0 || start_y > room_height)
    {
        start_x = clamp(start_x, 8, room_width - 8);
        start_y = clamp(start_y, 8, room_height - 8);
        show_debug_message("AVISO: instância fora do room, posição corrigida para pathfinding");
    }
    
    var end_x = _alvo.area_x;
    var end_y = _alvo.area_y;

    var sx = start_x div 16;
    var sy = start_y div 16;
    for (var xx = -2; xx <= 2; xx++)
        for (var yy = -2; yy <= 2; yy++)
            mp_grid_clear_cell(grid, sx + xx, sy + yy);

    var ex = end_x div 16;
    var ey = end_y div 16;
    for (var xx = -1; xx <= 1; xx++)
        for (var yy = -1; yy <= 1; yy++)
            mp_grid_clear_cell(grid, ex + xx, ey + yy);
			
    var ok = mp_grid_path(grid, path, start_x, start_y, end_x, end_y, true);
    if (!ok || path_get_length(path) <= 0)
    {
        show_debug_message("PATH FAIL: " + object_get_name(_inst.object_index));
        _inst.seguindo = false;
        return false;
    }
    _inst.seguindo = true;
    with (_inst) { path_start(caminho, velocidade, path_action_stop, false); }
    return true;
}

