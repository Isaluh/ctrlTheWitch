function scr_limpar_fase()
{
    // Para os spawns do controller
    if (instance_exists(obj_npc_controller))
    {
        with (obj_npc_controller)
        {
			fase = global.fases[global.fase_atual];

		    npc_restantes = fase.npc_total;
		    npc_vivos = 0;
	
            spawn_ativo = false;

            alarm[0] = -1;
            alarm[1] = -1;
        }
    }

    // Destrói todos os NPCs da camada
    with (obj_npc_parent)
    {
        instance_destroy();
    }

    // Limpa referências e libera as paradas
    with (obj_parada)
    {
		scr_devolver_palavra(palavra.original);
		
        npcAtual = noone;

        disponivel = true;

        palavra = {
            original: "",
            texto: "",
            visivel: false,
            bloqueada: true
        };

        balao = {
            visivel: false
        };

        pedido = {
            itens: [],
            visivel: false
        };
    }

    // Limpa as listas
    with (obj_parada_caixa)
    {
        ds_list_clear(npcs);
        ds_list_clear(npcs_chegos);
    }
	
	ds_list_clear(global.inventario);
	obj_player.x = 716;
	obj_player.y = 315;
}