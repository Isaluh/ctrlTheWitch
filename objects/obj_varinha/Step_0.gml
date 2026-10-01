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
    gabarito = dados[1];
    
    // posições
    var x_inicio = 0.30;
    var x_fim = 0.70;
    
    var espacamento = (x_fim - x_inicio) / 3;

	var y_linha_1 = 0.26;
	var y_linha_2 = 0.4;
	var y_linha_3 = 0.54;

	// LINHA 1 - 4 ITENS
	for (var i = 0; i < 4; i++) {
	    var item = itens[| i];

	    var x_item = x_inicio + (espacamento * i);

	    ds_list_add(global.info_minigame, {
	        texto: item.texto,
	        desenho: item.sprite,
	        x: x_item,
	        y: y_linha_1,
	        variacao: TIPO_FONTE.ACAO,
	        acao: item.acao
	    });
	}

	// LINHA 2 - 3 ITENS, intercalada
	for (var i = 0; i < 3; i++) {
	    var item = itens[| i + 4];

	    var x_item = x_inicio + (espacamento * i) + (espacamento * 0.5);

	    ds_list_add(global.info_minigame, {
	        texto: item.texto,
	        desenho: item.sprite,
	        x: x_item,
	        y: y_linha_2,
	        variacao: TIPO_FONTE.ACAO,
	        acao: item.acao
	    });
	}

	// LINHA 3 - 4 ITENS
	for (var i = 0; i < 4; i++) {
	    var item = itens[| i + 7];

	    var x_item = x_inicio + (espacamento * i);

	    ds_list_add(global.info_minigame, {
	        texto: item.texto,
	        desenho: item.sprite,
	        x: x_item,
	        y: y_linha_3,
	        variacao: TIPO_FONTE.ACAO,
	        acao: item.acao
	    });
	}
}


function opcoes(alvo)
{
    // ==========================================
    // JÁ FOI SELECIONADO?
    // ==========================================
    for (var i = 0; i < array_length(selecionados); i++)
    {
        if (selecionados[i] == alvo)
        {
            return;
        }
    }


    // ==========================================
    // LIMITE DE 3 ESCOLHAS
    // ==========================================
    if (array_length(selecionados) >= 3)
    {
        return;
    }


    // ==========================================
    // ADICIONA
    // ==========================================
    array_push(selecionados, alvo);


    // ==========================================
    // COMPLETOU AS 3 OPÇÕES
    // ==========================================
    if (array_length(selecionados) == 3)
    {
        var correto = true;


        // Cada selecionado precisa estar no gabarito
        for (var i = 0; i < array_length(selecionados); i++)
        {
            var encontrou = false;

            for (var j = 0; j < ds_list_size(gabarito); j++)
            {
                if (selecionados[i] == gabarito[| j].acao)
                {
                    encontrou = true;
                    break;
                }
            }

            if (!encontrou)
            {
                correto = false;
                break;
            }
        }


        // ======================================
        // ACERTO
        // ======================================
        if (correto)
        {
            varinha_aberto = false;

            global.estado_atual_jogo = ESTADO_JOGO.FASE;
            global.minigame_atual = noone;

            obj_player.item_pegar_sucesso();

            return;
        }
		else{
			global.estado_atual_jogo = ESTADO_JOGO.FASE;
            global.minigame_atual = noone;
			
			varinha_aberto = false;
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