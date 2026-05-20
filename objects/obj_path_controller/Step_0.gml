function ir_para(_obj, _alvo, _usar_aproximacao = true)
{
    if (!instance_exists(_obj) || !instance_exists(_alvo)) return;

    quem_esta_andando = _obj;
    alvo = _alvo;

    // NOVO
    usar_aproximacao = _usar_aproximacao;

    // Atualiza o grid de colisões
    mp_grid_clear_all(grid);
    mp_grid_add_instances(grid, obj_colisao, false);
    path_clear_points(caminho);

    var start_x = quem_esta_andando.x;
    var start_y = quem_esta_andando.y;

    var end_x = alvo.area_x;
    var end_y = alvo.area_y;

    // Libera a célula inicial
    mp_grid_clear_cell(grid, start_x div 16, start_y div 16);

    // Libera célula do alvo
    mp_grid_clear_cell(grid, end_x div 16, end_y div 16);

    // =====================================================
    // TENTA IR DIRETO
    // =====================================================

    var ok = mp_grid_path(
        grid,
        caminho,
        start_x,
        start_y,
        end_x,
        end_y,
        true
    );

    // =====================================================
    // APROXIMAÇÃO
    // Só usa se permitido
    // =====================================================

    if (!ok && usar_aproximacao)
    {
        var dist_raio =
            quem_esta_andando.area_aprox +
            alvo.area_aprox;

        var dir = point_direction(
            start_x,
            start_y,
            end_x,
            end_y
        );

        end_x -= lengthdir_x(dist_raio, dir);
        end_y -= lengthdir_y(dist_raio, dir);

        ok = mp_grid_path(
            grid,
            caminho,
            start_x,
            start_y,
            end_x,
            end_y,
            true
        );
    }

    show_debug_message("OK PATH GENÉRICO: " + string(ok));

    // =====================================================
    // INICIA O MOVIMENTO
    // =====================================================

    if (ok)
    {
        seguindo = true;

        with (quem_esta_andando)
        {
            path_start(
                other.caminho,
                velocidade,
                path_action_stop,
                false
            );
        }
    }
    else
    {
        show_debug_message("Não foi possível encontrar nenhum caminho até o alvo.");

        alvo = noone;
        quem_esta_andando = noone;
        seguindo = false;
    }
}

// =========================================================
// MONITORAMENTO DO MOVIMENTO
// =========================================================

if (
    seguindo &&
    instance_exists(quem_esta_andando) &&
    instance_exists(alvo)
)
{
    var chegou = false;

    // =====================================================
    // MODO APROXIMAÇÃO
    // =====================================================

    if (usar_aproximacao)
    {
        var dist = point_distance(
            quem_esta_andando.x,
            quem_esta_andando.y,
            alvo.area_x,
            alvo.area_y
        );

        var limite_proximidade =
            quem_esta_andando.area_aprox +
            alvo.area_aprox;

        chegou = dist <= (limite_proximidade + 2);
    }

    // =====================================================
    // MODO EXATO
    // =====================================================

    else
    {
        chegou = (quem_esta_andando.path_index == -1);
    }

    // =====================================================
    // CHEGOU
    // =====================================================

    if (chegou)
    {
        show_debug_message("Chegou ao destino com sucesso!");

        with (quem_esta_andando)
        {
            path_end();
        }

        seguindo = false;
        alvo = noone;
        quem_esta_andando = noone;
    }

    // =====================================================
    // SEGURANÇA ANTILIMBO
    // =====================================================

    if (
        seguindo &&
        instance_exists(quem_esta_andando)
    )
    {
        if (
            quem_esta_andando.path_index == -1 &&
            usar_aproximacao
        )
        {
            show_debug_message("Objeto parou antes ou ficou preso.");

            seguindo = false;
            alvo = noone;
            quem_esta_andando = noone;
        }
    }
}