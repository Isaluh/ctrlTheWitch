event_inherited();

function fazer_acao(){
	feitico_aberto = true
	global.estado_atual_jogo = ESTADO_JOGO.MINIGAME
	global.minigame_atual = MINIGAME_TIPO.FEITICO
	tempo.correndo = tempo.max;
	
	// limpa ações anteriores
    ds_list_clear(global.info_minigame);

    var listas = scr_minigame_feitico();
	
    var itens = listas[0];
    gabarito = listas[1];
	
	selecionados = [];
	
	 // Padrão sorteado
    var padrao = gabarito[| 0];

    // Popular info_minigame com os pontos na ordem correta
    for (var i = 0; i < array_length(padrao.pontos); i++)
    {
        var ponto = padrao.pontos[i];

        ds_list_add(global.info_minigame, {
            texto: ponto.letra,
            x: ponto.u,
            y: ponto.v,
            indice: i,
            variacao: TIPO_FONTE.ACAO,
			acao: ponto.letra
        });
    }

}

function opcoes(alvo)
{
    var padrao = gabarito[| 0];
    var quantidade = array_length(padrao.pontos);

    // Índice da próxima letra esperada
    var indice = array_length(selecionados);

    // Não aceita entradas além da quantidade de pontos
    if (indice >= quantidade)
    {
        return;
    }

    // Letra esperada nesta posição
    var esperado = padrao.pontos[indice].letra;

    // Se a letra estiver errada, reinicia a sequência
    if (alvo != esperado)
    {
        selecionados = [];
        return;
    }

    // Letra correta: adiciona à sequência
    array_push(selecionados, alvo);

    // Ainda faltam letras
    if (array_length(selecionados) < quantidade)
    {
        return;
    }

    // SUCESSO: sequência completa e correta
    feitico_aberto = false;
    global.estado_atual_jogo = ESTADO_JOGO.FASE;
    global.minigame_atual = noone;

    obj_player.item_pegar_sucesso();
}

if (feitico_aberto)
{
    tempo.correndo -= delta_time / 1000000;

    if (tempo.correndo <= 0)
    {
        tempo.correndo = 0;

        // Fecha o minigame
        feitico_aberto = false; 

        global.estado_atual_jogo = ESTADO_JOGO.FASE;
        global.minigame_atual = noone;

        // Opcional: limpa a seleção
        selecionados = [];
    }
}