event_inherited();

function fazer_acao(){
	pocao_aberta = true
	global.estado_atual_jogo = ESTADO_JOGO.MINIGAME
	global.minigame_atual = MINIGAME_TIPO.POCAO
	tempo.correndo = tempo.max;
	
	// limpa ações anteriores
    ds_list_clear(global.info_minigame);

    // Gera os itens e o gabarito
    var listas = scr_minigame_pocao();

    itens_pocao = listas[0];
    gabarito_pocao = listas[1];

	ds_list_add(global.info_minigame, {
		desenho: spr_seta,
	    texto: "",
	    x: 0.2,
	    y: 0.2,
	    variacao: TIPO_FONTE.ACAO,
		acao: ""
	});
	
	ds_list_add(global.info_minigame, {
		desenho: spr_seta_con,
	    texto: "",
	    x: 0.4,
	    y: 0.4,
	    variacao: TIPO_FONTE.ACAO,
		acao: ""
	});
	
	ds_list_add(global.info_minigame, {
		desenho: spr_enter,
	    texto: "",
	    x: 0.5,
	    y: 0.5        ,
	    variacao: TIPO_FONTE.ACAO,
		acao: ""
	});
}

//function opcoes(alvo)
//{
//    var padrao = gabarito[| 0];
//    var quantidade = array_length(padrao.pontos);

//    // Índice da próxima letra esperada
//    var indice = array_length(selecionados);

//    // Não aceita entradas além da quantidade de pontos
//    if (indice >= quantidade)
//    {
//        return;
//    }

//    // Letra esperada nesta posição
//    var esperado = padrao.pontos[indice].letra;

//    // Se a letra estiver errada, reinicia a sequência
//    if (alvo != esperado)
//    {
//        selecionados = [];
//        return;
//    }

//    // Letra correta: adiciona à sequência
//    array_push(selecionados, alvo);

//    // Ainda faltam letras
//    if (array_length(selecionados) < quantidade)
//    {
//        return;
//    }

//    // SUCESSO: sequência completa e correta
//    feitico_aberto = false;
//    global.estado_atual_jogo = ESTADO_JOGO.FASE;
//    global.minigame_atual = noone;

//    obj_player.item_pegar_sucesso();
//}

if (pocao_aberta)
{
    tempo.correndo -= delta_time / 1000000;

    if (tempo.correndo <= 0)
    {
        tempo.correndo = 0;

        // Fecha o minigame
        pocao_aberta = false; 

        global.estado_atual_jogo = ESTADO_JOGO.FASE;
        global.minigame_atual = noone;

        // Opcional: limpa a seleção
        selecionados = [];
    }
}