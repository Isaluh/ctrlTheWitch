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
	dados = scr_minigame_varinha();
    
    var itens = dados[0];
    var gabarito = dados[1];
    
    // posições
    var x_inicio = 0.20;
    var x_fim = 0.80;
    
    var espacamento = (x_fim - x_inicio) / 5;
    
    var y_linha_1 = 0.24;
    var y_linha_2 = 0.38;
    
    
    // =========================
    // LINHA 1 - 6 ITENS
    // =========================
    
    for (var i = 0; i < 6; i++) {
        
        var item = itens[| i];
        
        var x_item = x_inicio + (espacamento * i);
        
        ds_list_add(
            global.info_minigame,
            {
                texto: item.texto,
                desenho: item.sprite,
                x: x_item,
                y: y_linha_1,
                variacao: TIPO_FONTE.ACAO,
				acao: item.acao
            }
        );
    }
    
    
    // =========================
    // LINHA 2 - 5 ITENS
    // =========================
    
    // Começa deslocada meia posição para ficar intercalada
    for (var i = 0; i < 5; i++) {
        
        var item = itens[| i + 6];
        
        var x_item = x_inicio + (espacamento * i) + (espacamento * 0.5);
        
        ds_list_add(
            global.info_minigame,
            {
                texto: item.texto,
                desenho: item.sprite,
                x: x_item,
                y: y_linha_2,
                variacao: TIPO_FONTE.ACAO,
				acao: item.acao
            }
        );
    }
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