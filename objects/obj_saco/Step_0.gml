event_inherited();

function fazer_acao(){
	saco_aberto = true
	global.estado_atual_jogo = ESTADO_JOGO.MINIGAME
	
	// limpa ações anteriores
    ds_list_clear(info_minigame);

    // =================================
    // SLOTS DO INVENTÁRIO
    // =================================

    var total_itens = global.slots;

    for (var i = 0; i < total_itens; i++)
    {
        var tecla = string(i + 1);

        ds_list_add(
            info_minigame,
            {
                texto: tecla,
                x: 0,
                y: 0,
                variacao: TIPO_FONTE.ACAO,
                acao: tecla
            }
        );
    }

    // =================================
    // AÇÕES FIXAS
    // =================================

    ds_list_add(
        info_minigame,
        {
            texto: "Sair",
            x: 0.616,
            y: 0.767,
            variacao: TIPO_FONTE.ACAO,
            acao: "Sair"
        }
    );

    ds_list_add(
        info_minigame,
        {
            texto: "Empacotar",
            x: 0.718,
            y: 0.767,
            variacao: TIPO_FONTE.ACAO,
            acao: "Empacotar"
        }
    );
}

if(saco_aberto)
{
	var tecla = keyboard_lastchar;
	keyboard_lastchar = "";

	//switch (global.digitado)
    //{
    //    case "Empacotar":
    //        // fazer próxima etapa
    //    break;

    //    case "Sair":
    //        itens_selecionados = [];
    //        saco_aberto = false;
    //        global.estado_atual_jogo = ESTADO_JOGO.FASE;
    //    break;
    //}

    // =========================
    // SELEÇÃO DOS SLOTS
    // =========================

    if (tecla != "")
    {
        var numero = real(keyboard_lastchar);
		show_debug_message("numero pego: " + string(numero))

        // garante que realmente é um número válido
        if (numero >= 1 && numero <= global.slots)
        {
			show_debug_message("dentro de slots")
            var indice = numero - 1;

            // Só seleciona se ainda não estiver selecionado
            var pos = array_find_index(itens_selecionados, indice);

            if (pos == -1)
            {
                array_push(itens_selecionados, indice);
            }
            else
            {
                array_delete(itens_selecionados, pos, 1);
            }

            // MUITO IMPORTANTE:
            // limpar depois de processar o número
            keyboard_lastchar = "";
        }
    }
}

function slot_selecionado(_indice)
{
    return array_contains(itens_selecionados, _indice);
}