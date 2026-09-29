event_inherited();

function fazer_acao(){
	varinha_aberto = true
	global.estado_atual_jogo = ESTADO_JOGO.MINIGAME
	global.minigame_atual = MINIGAME_TIPO.VARINHA
	tempo.correndo = tempo.max;
	
	// limpa ações anteriores
    ds_list_clear(global.info_minigame);

	selecionados = [];
	
	//popular info minigame
}

//ARRUMAR ISSO AQUI
function opcoes(alvo)
{
    var indice = -1;

	for (var i = 0; i < array_length(selecionados); i++)
	{
	    if (selecionados[i] == alvo)
	    {
	        indice = i;
	        break;
	    }
	}

	// Já está selecionado → remove
	if (indice != -1)
	{
	    array_delete(selecionados, indice, 1);
	    return;
	}

    // É UMA INTENÇÃO
    var eh_intencao = false;

    for (var i = 0; i < ds_list_size(intencoes); i++)
    {
        if (intencoes[| i] == alvo)
        {
            eh_intencao = true;
            break;
        }
    }


    // Conta quantas intenções já foram selecionadas
    var total_intencoes = 0;

    for (var i = 0; i < array_length(selecionados); i++)
    {
        for (var j = 0; j < ds_list_size(intencoes); j++)
        {
            if (intencoes[| j] == selecionados[i])
            {
                total_intencoes++;
                break;
            }
        }
    }

    // LIMITA INTENÇÕES A 2
    if (eh_intencao && total_intencoes >= 2)
    {
        return;
    }

    // ADICIONA
    array_push(selecionados, alvo);

    // COMPLETOU AS 3 OPÇÕES
    if (array_length(selecionados) == 3)
    {
        var correto = true;

        // Compara os 3 elementos com o gabarito,
        for (var i = 0; i < 3; i++)
	    {
	        if (selecionados[i] != gabarito[| i])
	        {
	            correto = false;
	            break;
	        }
	    }

        // SUCESSO
        if (correto)
        {
            // FECHA MINIGAME COM SUCESSO
            varinha_aberto = false;
            global.estado_atual_jogo = ESTADO_JOGO.FASE;
			global.minigame_atual = noone
			
			obj_player.item_pegar_sucesso()
        }
        else
        {
            selecionados = [];
        }
    }
}

if (varinha_aberto)
{
    tempo.correndo -= delta_time / 1000000;

    if (tempo.correndo <= 0)
    {
        tempo.correndo = 0;

        // Fecha o minigame
        varinha_aberto = false; 

        global.estado_atual_jogo = ESTADO_JOGO.FASE;
        global.minigame_atual = noone;

        // Opcional: limpa a seleção
        selecionados = [];
    }
}