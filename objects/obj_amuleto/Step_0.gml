event_inherited();

function fazer_acao(){
	amuleto_aberto = true
	global.estado_atual_jogo = ESTADO_JOGO.MINIGAME
	global.minigame_atual = MINIGAME_TIPO.AMULETO
	tempo.correndo = tempo.max;
	
	// limpa ações anteriores
    ds_list_clear(global.info_minigame);

    var listas = scr_minigame_amuleto();
	intencoes = listas[0];
	dominios = listas[1];
	gabarito = listas[2];
	
	selecionados = [];
	
	// GABARITO
	var x_gabarito = [0.4, 0.5, 0.6];

	for (var i = 0; i < 3; i++)
	{
	    var palavra = gabarito[| i];
	    var texto_exibido = "";
	    var letra_revelada = false;

	    for (var j = 1; j <= string_length(palavra); j++)
	    {
	        if (irandom(1) == 1)
	        {
	            texto_exibido += string_char_at(palavra, j);
	            letra_revelada = true;
	        }
	        else
	        {
	            texto_exibido += "_";
	        }
	    }

	    // Garante que pelo menos uma letra apareça
	    if (!letra_revelada)
	    {
	        var letra = irandom_range(1, string_length(palavra));

	        texto_exibido = "";

	        for (var j = 1; j <= string_length(palavra); j++)
	        {
	            if (j == letra)
	                texto_exibido += string_char_at(palavra, j);
	            else
	                texto_exibido += "_";
	        }
	    }

	    ds_list_add(
	        global.info_minigame,
	        {
	            texto: texto_exibido,
	            x: x_gabarito[i],
	            y: 0.24,
	            variacao: TIPO_FONTE.ACAO,
	        }
	    );
	}
	
	
	// INTENÇÕES
	var colunas_x_intencoes = [0.3, 0.4];
	var inicio_y = 0.36;
	var espacamento_y = 0.035;

	var total_intencoes = ds_list_size(intencoes);
	var linhas_intencoes = ceil(total_intencoes / 2);

	for (var i = 0; i < total_intencoes; i++)
	{
	    var coluna = floor(i / linhas_intencoes);
	    var linha = i mod linhas_intencoes;

	    var palavra = intencoes[| i];

	    ds_list_add(
	        global.info_minigame,
	        {
	            texto: palavra,
	            x: colunas_x_intencoes[coluna],
	            y: inicio_y + (linha * espacamento_y),
	            variacao: TIPO_FONTE.ACAO,
	            acao: palavra,
	            bloqueada: array_length(selecionados) >= 2
	        }
	    );
	}
	
	ds_list_add(
	    global.info_minigame,
	    {
	        texto: "",
			desenho: "obj_linha",
	        x: 0.45,
	        y: 0.36,
	    }
	);


	// DOMÍNIOS
	var colunas_x_dominios = [0.5, 0.6];

	var total_dominios = ds_list_size(dominios);
	var linhas_dominios = ceil(total_dominios / 2);

	for (var i = 0; i < total_dominios; i++)
	{
	    var coluna = floor(i / linhas_dominios);
	    var linha = i mod linhas_dominios;

	    var palavra = dominios[| i];

	    ds_list_add(
	        global.info_minigame,
	        {
	            texto: palavra,
	            x: colunas_x_dominios[coluna],
	            y: inicio_y + (linha * espacamento_y),
	            variacao: TIPO_FONTE.ACAO,
	            acao: palavra
	        }
	    );
	}
}

function opcoes(alvo)
{
	
	show_debug_message("minigame amuleto chegamos na opção: " + string(alvo))
	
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
            amuleto_aberto = false;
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

if (amuleto_aberto)
{
    tempo.correndo -= delta_time / 1000000;

    if (tempo.correndo <= 0)
    {
        tempo.correndo = 0;

        // Fecha o minigame
        amuleto_aberto = false; 

        global.estado_atual_jogo = ESTADO_JOGO.FASE;
        global.minigame_atual = noone;

        // Opcional: limpa a seleção
        selecionados = [];
    }
}