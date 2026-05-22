//function ir_para(_obj, _alvo)
//{
//    if (!instance_exists(_obj) || !instance_exists(_alvo)) return;

//    quem_esta_andando = _obj;
//    alvo = _alvo;

//    // Atualiza o grid de colisões
//    mp_grid_clear_all(grid);
//    mp_grid_add_instances(grid, obj_colisao, false);
//    path_clear_points(caminho);

//    var start_x = quem_esta_andando.x;
//    var start_y = quem_esta_andando.y;
//    var end_x = alvo.area_x;
//    var end_y = alvo.area_y;

//    // Libera a célula inicial do objeto que vai andar
//    var sx = start_x div 16;
//	var sy = start_y div 16;

//	for (var xx = -1; xx <= 1; xx++)
//	{
//	    for (var yy = -1; yy <= 1; yy++)
//	    {
//	        mp_grid_clear_cell(grid, sx + xx, sy + yy);
//	    }
//	}
    
//    // IMPORTANTE: Libera também temporariamente a célula do próprio ALVO.
//    // Se o alvo for um sólido (como a mesa), o player precisa conseguir criar o path até ele.
//    var ex = end_x div 16;
//	var ey = end_y div 16;

//	for (var xx = -1; xx <= 1; xx++)
//	{
//	    for (var yy = -1; yy <= 1; yy++)
//	    {
//	        mp_grid_clear_cell(grid, ex + xx, ey + yy);
//	    }
//	}

//    // Primeira tentativa: Ir direto ao centro do alvo
//    var ok = mp_grid_path(grid, caminho, start_x, start_y, end_x, end_y, true);

//    // Segunda tentativa (Caso falhe): Se o centro for um obstáculo impenetrável
//    if (!ok)
//    {
//        // Procura a posição livre mais próxima ao redor das coordenadas do alvo
//        var pos_livre_x = end_x;
//        var pos_livre_y = end_y;
        
//        // mp_grid_get_cell indica 0 se a célula estiver livre
//        if (mp_grid_path(grid, caminho, start_x, start_y, end_x, end_y, true) == false)
//        {
//            // Força o caminho a tentar chegar o mais perto possível usando uma função nativa de aproximação
//            // Ela vai traçar o caminho até a última célula vazia colada no obstáculo
//            var dist_raio = quem_esta_andando.area_aprox + alvo.area_aprox;
//            var dir = point_direction(start_x, start_y, end_x, end_y);
            
//            end_x -= lengthdir_x(dist_raio, dir);
//            end_y -= lengthdir_y(dist_raio, dir);
            
//            // Tenta criar o path para essa nova posição recuada
//            ok = mp_grid_path(grid, caminho, start_x, start_y, end_x, end_y, true);
//        }
//    }

//    show_debug_message("OK PATH GENÉRICO: " + string(ok));

//    if (ok)
//    {
//        seguindo = true;
//        with (quem_esta_andando)
//        {
//            path_start(other.caminho, velocidade, path_action_stop, false);
//        }
//    }
//    else
//    {
//        show_debug_message("Não foi possível encontrar nenhum caminho até o alvo.");
//        alvo = noone;
//        quem_esta_andando = noone;
//        seguindo = false;
//    }
//}

//// 2. MONITORAMENTO DO MOVIMENTO
//if (seguindo && instance_exists(quem_esta_andando) && instance_exists(alvo))
//{
//    // Distância real entre quem está andando e as coordenadas do alvo
//    var dist = point_distance(quem_esta_andando.x, quem_esta_andando.y, alvo.area_x, alvo.area_y);
//    var limite_proximidade = quem_esta_andando.area_aprox + alvo.area_aprox;

//    // Checou na distância de aproximação? (Adicionado +2 de margem para precisão do grid)
//    if (dist <= (limite_proximidade + 2))
//    {
//        show_debug_message("Chegou ao destino com sucesso!");

//        with (quem_esta_andando)
//        {
//            path_end();
//        }

//        // --- SUCESSO! COLOQUE SUA LÓGICA DE INTERAÇÃO AQUI ---
        
//        // Reseta o controlador para a próxima ordem
//        seguindo = false;
//        alvo = noone;
//        quem_esta_andando = noone;
//    }
    
//    // CASO DE SEGURANÇA ANTILIMBO:
//    // Primeiro checamos se "seguindo" ainda é true e se a instância existe. 
//    // Se "seguindo" já virou false lá em cima, o GameMaker ignora esse bloco e não crasha!
//    if (seguindo && instance_exists(quem_esta_andando))
//    {
//        if (quem_esta_andando.path_index == -1)
//        {
//            show_debug_message("Objeto parou antes ou ficou preso em colisão. Cancelando.");
//            seguindo = false;
//            alvo = noone;
//            quem_esta_andando = noone;
//        }
//    }
//}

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

//if (mouse_check_button_pressed(mb_left))
//{
//    var parada = instance_position(
//        mouse_x,
//        mouse_y,
//        obj_parada
//    );

//    if (parada != noone)
//    {
//		show_debug_message("pegou parada")
//        var npc = instance_find(obj_frankenstein, 0);

//        if (npc != noone)
//        {
//			show_debug_message("pegou npc")
//            ir_para(npc, parada);
//        }
		
//		ir_para(obj_player, parada);
//    }
//}