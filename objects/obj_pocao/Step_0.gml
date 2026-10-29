 event_inherited();

function fazer_acao(alvo){
	inst_alvo = alvo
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
	
	// Estado inicial do carrossel
	indice_carrossel_pocao = 0;

	// Guarda quais itens já foram selecionados no Enter
	itens_pocao_confirmados = array_create(ds_list_size(itens_pocao), false);

	ds_list_add(global.info_minigame, {
		desenho: spr_seta,
	    texto: "",
	    x: 0.55,
	    y: 0.48,
	    variacao: TIPO_FONTE.ACAO,
		acao: ""
	});
	
	ds_list_add(global.info_minigame, {
		desenho: spr_seta_con,
	    texto: "",
	    x: 0.45,
	    y: 0.48,
	    variacao: TIPO_FONTE.ACAO,
		acao: ""
	});
	
	ds_list_add(global.info_minigame, {
		desenho: spr_enter,
	    texto: "",
	    x: 0.5,
	    y: 0.6,
	    variacao: TIPO_FONTE.ACAO,
		acao: ""
	});
}

if (pocao_aberta)
{
	var total_itens = ds_list_size(itens_pocao);
    var total_gabarito = ds_list_size(gabarito_pocao);

    // Evita executar caso as listas estejam vazias
    if (total_itens > 0 && total_gabarito > 0)
    {
        // -------------------------
        // SETA DIREITA OU D
        // -------------------------

        if (keyboard_check_pressed(vk_right)
        || keyboard_check_pressed(ord("D")))
        {
            indice_carrossel_pocao++;

            if (indice_carrossel_pocao >= total_itens)
            {
                indice_carrossel_pocao = 0;
            }
        }

        // -------------------------
        // SETA ESQUERDA OU A
        // -------------------------

        if (keyboard_check_pressed(vk_left)
        || keyboard_check_pressed(ord("A")))
        {
            indice_carrossel_pocao--;

            if (indice_carrossel_pocao < 0)
            {
                indice_carrossel_pocao = total_itens - 1;
            }
        }

        // -------------------------
        // ENTER: SELECIONAR ITEM
        // -------------------------

        if (keyboard_check_pressed(vk_down)
        || keyboard_check_pressed(vk_enter))
        {
            // Pega o sprite selecionado
            var item_selecionado =
                itens_pocao[| indice_carrossel_pocao];

            // Próxima posição esperada no gabarito
            var indice_resposta = array_length(selecionados);

            // Impede selecionar além do gabarito
            if (indice_resposta < total_gabarito)
            {
                var item_esperado =
                    gabarito_pocao[| indice_resposta];

                // -------------------------
                // ITEM CORRETO
                // -------------------------

                if (item_selecionado == item_esperado)
                {
                    array_push(selecionados, item_selecionado);

                    itens_pocao_confirmados[indice_carrossel_pocao] = true;

                    // Todos os itens foram selecionados corretamente
                    if (array_length(selecionados) >= total_gabarito)
                    {
                        pocao_aberta = false;

                        global.estado_atual_jogo = ESTADO_JOGO.FASE;
                        global.minigame_atual = noone;
						
						obj_caldeirao.em_tempo = true
						obj_caldeirao.inst_alvo = inst_alvo

                        //obj_player.item_pegar_sucesso();
                    }
                }
                else
                {
                    // -------------------------
                    // ITEM ERRADO: REINICIAR
                    // -------------------------

                    selecionados = [];

                    for (var i = 0; i < array_length(itens_pocao_confirmados); i++)
                    {
                        itens_pocao_confirmados[i] = false;
                    }
                }
            }
        }
    }
	
	//TEMPO
	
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