function scr_minigame_amuleto() {
    
    var intencoes = ds_list_create();
    var dominios = ds_list_create();
    var gabarito = ds_list_create();
    
    
    // INTENÇÕES
    ds_list_add(intencoes,
        "Proteção",
        "Prosperidade",
        "Coragem",
        "Sabedoria",
        "Saúde",
        "Paixão",
        "Sorte",
        "Força",
        "Paz",
        "Vitória",
        "Fertilidade",
        "Esperança",
        "Harmonia",
        "Liberdade",
        "Longevidade",
        "Inspiração",
        "Serenidade",
        "Determinação",
        "Boa Colheita",
        "Sucesso"
    );
    
    // DOMÍNIOS
    ds_list_add(dominios,
        "Sol",
        "Lua",
        "Mar",
        "Guerra",
        "Fortuna",
        "Conhecimento",
        "Amor",
        "Morte",
        "Floresta",
        "Tempestade",
        "Fogo",
        "Terra",
        "Sonhos",
        "Caça",
        "Colheita",
        "Música",
        "Vento",
        "Montanha",
        "Água",
        "Vida"
    );
    
	// SORTEIA O GABARITO
	var indice_intencao_1 = irandom(ds_list_size(intencoes) - 1);
	var indice_intencao_2 = irandom(ds_list_size(intencoes) - 1);

	// Garante que as duas intenções sejam diferentes
	while (indice_intencao_2 == indice_intencao_1) {
	    indice_intencao_2 = irandom(ds_list_size(intencoes) - 1);
	}

	var indice_dominio = irandom(ds_list_size(dominios) - 1);

	// GABARITO
	ds_list_add(gabarito,
	    intencoes[| indice_intencao_1],
	    intencoes[| indice_intencao_2],
	    dominios[| indice_dominio]
	);
    
    // RETORNO
    return [
        intencoes,
        dominios,
        gabarito
    ];
}

function scr_minigame_varinha() {
    
    var itens = ds_list_create();
    var gabarito = ds_list_create();
    
    // ITENS DA VARINHA
    ds_list_add(itens,
        {
            texto: "Pena de fênix",
            acao: "fênix",
            sprite: spr_pena
        },
        {
            texto: "Chifre de unicórnio",
            acao: "unicórnio",
            sprite: spr_chifre
        },
        {
            texto: "Coração de dragão",
            acao: "dragão",
            sprite: spr_coracao
        },
        {
            texto: "Cerejeira",
            acao: "Cerejeira",
            sprite: spr_cerejeira
        },
        {
            texto: "Salgueiro",
            acao: "Salgueiro",
            sprite: spr_salgueiro
        },
        {
            texto: "Carvalho",
            acao: "Carvalho",
            sprite: spr_carvalho
        },
        {
            texto: "Pedra da lua",
            acao: "lua",
            sprite: spr_pedra_lua
        },
        {
            texto: "Caveira",
            acao: "Caveira",
            sprite: spr_caveira
        },
        {
            texto: "Fitas",
            acao: "Fitas",
            sprite: spr_fitas
        },
        {
            texto: "Dente de leão",
            acao: "leão",
            sprite: spr_dente_leao
        },
        {
            texto: "Espinhos",
            acao: "Espinhos",
            sprite: spr_espinhos
        }
    );
    
    var quantidade_gabarito = 3;
	while (ds_list_size(gabarito) < quantidade_gabarito) {
    
	    var indice = irandom(ds_list_size(itens) - 1);
	    var item = itens[| indice];
    
	    if (ds_list_find_index(gabarito, item) == -1) {
	        ds_list_add(gabarito, item);
	    }
	}

    
    return [
        itens,
        gabarito
    ];
}
