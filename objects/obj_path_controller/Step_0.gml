function ir_para(_inst, _alvo, _aproximado)
{
    var path = _inst.caminho;

    // ---------------------------------------------------------
    // Posição inicial
    // ---------------------------------------------------------
    var start_x = _inst.x;
    var start_y = _inst.y;

    if (start_x < 0 || start_x > room_width || start_y < 0 || start_y > room_height)
    {
        start_x = clamp(start_x, 8, room_width - 8);
        start_y = clamp(start_y, 8, room_height - 8);

        show_debug_message("AVISO: instância fora do room, posição corrigida para pathfinding");
    }

    // ---------------------------------------------------------
    // Destino
    // ---------------------------------------------------------
    var end_x = _alvo.area_x;
    var end_y = _alvo.area_y;
	
	if(_aproximado){
		end_x = _alvo.area_x;
		end_y = _alvo.area_y + _alvo.area_aprox;
	}
	
	// Debug visual da linha reta testada
	//global.debug_path_start_x = start_x;
	//global.debug_path_start_y = start_y;
	//global.debug_path_end_x = end_x;
	//global.debug_path_end_y = end_y;

	var reta_livre = collision_line(
	    start_x,
	    start_y,
	    end_x,
	    end_y,
	    obj_colisao,
	    false,
	    true
	) == noone;

	//global.debug_path_livre = reta_livre;


    // =========================================================
    // 1. TENTA IR EM LINHA RETA
    // =========================================================
    //
    // Se não existe colisão entre o jogador e o item,
    // não precisamos nem usar o mp_grid.
    //
    if (reta_livre)
    {
		
		show_debug_message("INDO DE LINHA RETA")
        path_clear_points(path);

        path_add_point(path, start_x, start_y, 100);
        path_add_point(path, end_x, end_y, 100);

        _inst.seguindo = true;

        with (_inst)
        {
            path_start(caminho, velocidade, path_action_stop, true);
        }

        return true;
    }


    // =========================================================
    // 2. TEM COLISÃO -> USA O MP_GRID
    // =========================================================

	show_debug_message("INDO DE COLISIONS")
    mp_grid_clear_all(grid);
    mp_grid_add_instances(grid, obj_colisao, false);


    // Libera a região em volta do início
    var sx = start_x div 16;
    var sy = start_y div 16;

    for (var xx = -2; xx <= 2; xx++)
    {
        for (var yy = -2; yy <= 2; yy++)
        {
            mp_grid_clear_cell(grid, sx + xx, sy + yy);
        }
    }


    // Libera a região em volta do destino
    var ex = end_x div 16;
    var ey = end_y div 16;

    for (var xx = -2; xx <= 2; xx++)
    {
        for (var yy = -2; yy <= 2; yy++)
        {
            mp_grid_clear_cell(grid, ex + xx, ey + yy);
        }
    }


    // ---------------------------------------------------------
    // Tenta encontrar caminho contornando as colisões
    // ---------------------------------------------------------
    var ok = mp_grid_path(
        grid,
        path,
        start_x,
        start_y,
        end_x,
        end_y,
        true
    );


    // =========================================================
    // 3. SE FALHOU, LIBERA MAIS AO REDOR E TENTA NOVAMENTE
    // =========================================================

    //if (!ok || path_get_length(path) <= 0)
    //{
	//	show_debug_message("LIBERANDO AREA MAIOR E TENTANDO DNV COM COLISIONS")
    //    // Libera uma área um pouco maior ao redor do início
    //    for (var xx = -4; xx <= 4; xx++)
    //    {
    //        for (var yy = -4; yy <= 4; yy++)
    //        {
    //            mp_grid_clear_cell(grid, sx + xx, sy + yy);
    //            mp_grid_clear_cell(grid, ex + xx, ey + yy);
    //        }
    //    }

    //    ok = mp_grid_path(
    //        grid,
    //        path,
    //        start_x,
    //        start_y,
    //        end_x,
    //        end_y,
    //        true
    //    );
    //}


    // =========================================================
    // 4. ÚLTIMO RECURSO
    // =========================================================
    //
    // Se mesmo assim não encontrou caminho, não deixa o comando
    // simplesmente morrer. Cria uma reta até o destino.
    //
    if (!ok || path_get_length(path) <= 0)
    {
		show_debug_message("DEU RUIM FORTE MAS VAI ASSIM MESMO")
        show_debug_message(
            "PATH FAIL: " + object_get_name(_inst.object_index)
            + " -> usando caminho direto"
        );

        path_clear_points(path);

        path_add_point(path, start_x, start_y, 100);
        path_add_point(path, end_x, end_y, 100);
    }


    // =========================================================
    // COMEÇA A SEGUIR
    // =========================================================

    _inst.seguindo = true;

    with (_inst)
    {
        path_start(caminho, velocidade, path_action_stop, true);
    }

    return true;
}



//function ir_para(_inst, _alvo)
//{
//    var path = _inst.caminho;
//    mp_grid_clear_all(grid);
//    mp_grid_add_instances(grid, obj_colisao, false);
    
//    // Clamp só se estiver fora do room
//    var start_x = _inst.x;
//    var start_y = _inst.y;
//    if (start_x < 0 || start_x > room_width || start_y < 0 || start_y > room_height)
//    {
//        start_x = clamp(start_x, 8, room_width - 8);
//        start_y = clamp(start_y, 8, room_height - 8);
//        show_debug_message("AVISO: instância fora do room, posição corrigida para pathfinding");
//    }
    
//    var end_x = _alvo.area_x;
//    var end_y = _alvo.area_y;

//    var sx = start_x div 16;
//    var sy = start_y div 16;
//    for (var xx = -2; xx <= 2; xx++)
//        for (var yy = -2; yy <= 2; yy++)
//            mp_grid_clear_cell(grid, sx + xx, sy + yy);

//    var ex = end_x div 16;
//    var ey = end_y div 16;
//    for (var xx = -1; xx <= 1; xx++)
//        for (var yy = -1; yy <= 1; yy++)
//            mp_grid_clear_cell(grid, ex + xx, ey + yy);
			
//    var ok = mp_grid_path(grid, path, start_x, start_y, end_x, end_y, true);
//    if (!ok || path_get_length(path) <= 0)
//    {
//        show_debug_message("PATH FAIL: " + object_get_name(_inst.object_index));
//        _inst.seguindo = false;
//        return false;
//    }
//    _inst.seguindo = true;
//    with (_inst) { path_start(caminho, velocidade, path_action_stop, false); }
//    return true;
//}

