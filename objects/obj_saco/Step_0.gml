event_inherited();

if (!melhoria_verificada)
{
    if (variable_instance_exists(id, "variante_melhoria"))
    {
        if (variante_melhoria == "SACO2")
        {
			//show_debug_message("temos 1")
			
            if (verificar_melhoria(TIPO_MELHORIAS.PACOTE))
            {
				
				//show_debug_message("TEM SIM A MELHORIA")
				
                if (global.fase_atual >= 3)
                {
					tamanho_sobreposicao_bancada = 160
					
                    visivel = true;
                    palavra.texto = scr_pegar_palavra();
                    palavra.visivel = true;
                    palavra.bloqueada = false;
                }
				else{
					visivel = false;
					scr_devolver_palavra(palavra.texto)
                    palavra.visivel = false;
                    palavra.bloqueada = true;
				}
            }else{
				
				visivel = false;
				scr_devolver_palavra(palavra.texto)
                palavra.visivel = false;
                palavra.bloqueada = true;
			}

            melhoria_verificada = true;
        }
    }
}

function fazer_acao(){

	global.saco_ativo = id;
	
	saco_aberto = true
	global.estado_atual_jogo = ESTADO_JOGO.MINIGAME
	
	// limpa ações anteriores
    ds_list_clear(global.info_minigame);

    // =================================
    // SLOTS DO INVENTÁRIO
    // =================================
	
    var total_itens = global.slots;

    for (var i = 0; i < total_itens; i++)
    {
        var tecla = string(i + 1);
		var tem_item = i < ds_list_size(global.inventario);

        ds_list_add(
            global.info_minigame,
            {
                texto: tecla,
                x: 0,
                y: 0,
                variacao: TIPO_FONTE.ACAO,
                acao: tecla,
				bloqueada: !tem_item
            }
        );
    }

    // =================================
    // AÇÕES FIXAS
    // =================================
	
	ds_list_add(
        global.info_minigame,
        {
            texto: "Max: " + string(global.fase_atual >= 4 ? 3 : 2) ,
            x: 0.5,
            y: 0.36,
            variacao: TIPO_FONTE.SUBTITULO,
        }
    );

    ds_list_add(
        global.info_minigame,
        {
            texto: "Sair",
            x: 0.547,
            y: 0.74,
            variacao: TIPO_FONTE.ACAO,
            acao: "Sair"
        }
    );

    ds_list_add(
        global.info_minigame,
        {
            texto: "Empacotar",
            x: 0.66,
            y: 0.74,
            variacao: TIPO_FONTE.ACAO,
            acao: "Empacotar"
        }
    );
}

function opcoes(alvo){
	
	//show_debug_message("estou em opcoes com alvo em: " + string(alvo))
	
	switch(alvo){
		case "Empacotar":
            // fazer próxima etapa
			em_tempo = true;
			palavra.bloqueada = true
		    possivel_pegar = false;

		    // Reseta o cronômetro
		    tempo.correndo = tempo.max;
			
			for (var i = array_length(itens_selecionados) - 1; i >= 0; i--)
			{
			    var numero_slot = itens_selecionados[i];
			    var indice = numero_slot - 1;

			    if (indice >= 0 && indice < ds_list_size(global.inventario))
			    {
			        var item = global.inventario[| indice];

			        // Mantém a ordem original
			        array_insert(itens_no_saco, 0, item);

			        // Tira do inventário
			        ds_list_delete(global.inventario, indice);
			    }
			}

		    // Aqui você pode fechar o menu do saco
		    opcoes("Sair")
        return;

        case "Sair":
			global.saco_ativo = noone;
            itens_selecionados = [];
            saco_aberto = false;
            global.estado_atual_jogo = ESTADO_JOGO.FASE;
        return;
	}
					
    var numero = real(alvo);
	//show_debug_message("numero slot selecionado: " + string(numero))

    if (numero < 1 || numero > global.slots)
        return;

    var indice = numero - 1;
	var item = global.inventario[| indice];

    if (indice >= ds_list_size(global.inventario) || item.variante == TIPO_EXTRA_ITEM.SACO)
    {
        //show_debug_message("slot vazio ou item é um saco -> bloqueado");
        return;
    }

    var pos = -1;

	for (var s = 0; s < array_length(itens_selecionados); s++)
	{
	    if (itens_selecionados[s] == numero)
	    {
	        pos = s;
	        break;
	    }
	}

	if (pos == -1)
	{
	    var limite_itens = (global.fase_atual >= 4) ? 3 : 2;

	    if (array_length(itens_selecionados) >= limite_itens)
	    {
	        //show_debug_message(
	        //    "Limite de itens atingido: " +
	        //    string(limite_itens)
	        //);

	        return;
	    }

	    array_push(itens_selecionados, numero);

	    //show_debug_message(
	    //    "Tamanho selecionado: " +
	    //    string(array_length(itens_selecionados)) +
	    //    "/" +
	    //    string(limite_itens)
	    //);
	}
	else
	{
	    array_delete(itens_selecionados, pos, 1);

	    //show_debug_message(
	    //    "Item removido. Tamanho selecionado: " +
	    //    string(array_length(itens_selecionados))
	    //);
	}
}