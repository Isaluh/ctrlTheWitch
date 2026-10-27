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

function scr_minigame_feitico() {

    var itens = ds_list_create();
    var gabarito = ds_list_create();
    
	ds_list_add(itens,

	    // PADRAO 1 - ZIGUE-ZAGUE CRUZADO
	    {
	        pontos: [
	            { u: 0.36, v: 0.34 }, // 0
	            { u: 0.48, v: 0.46 }, // 1
	            { u: 0.36, v: 0.58 }, // 2
	            { u: 0.62, v: 0.34 }, // 3
	            { u: 0.51, v: 0.57 }, // 4
	            { u: 0.64, v: 0.49 }, // 5
	            { u: 0.43, v: 0.37 }, // 6
	            { u: 0.57, v: 0.63 }  // 7
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2],
	            [2, 3],
	            [3, 4],
	            [4, 5],
	            [5, 6],
	            [6, 7]
	        ]
	    },

	    // PADRAO 2 - TRIANGULO ENTRECRUZADO
	    {
	        pontos: [
	            { u: 0.50, v: 0.30 }, // 0
	            { u: 0.64, v: 0.43 }, // 1
	            { u: 0.57, v: 0.61 }, // 2
	            { u: 0.39, v: 0.61 }, // 3
	            { u: 0.35, v: 0.42 }, // 4
	            { u: 0.55, v: 0.40 }, // 5
	            { u: 0.45, v: 0.51 }, // 6
	            { u: 0.61, v: 0.55 }, // 7
	            { u: 0.43, v: 0.34 }  // 8
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2],
	            [2, 3],
	            [3, 4],
	            [4, 5],
	            [5, 6],
	            [6, 7],
	            [7, 8]
	        ]
	    },

	    // PADRAO 3 - RAIO EM ZIGUE-ZAGUE
	    {
	        pontos: [
	            { u: 0.37, v: 0.32 }, // 0
	            { u: 0.53, v: 0.40 }, // 1
	            { u: 0.42, v: 0.47 }, // 2
	            { u: 0.62, v: 0.44 }, // 3
	            { u: 0.48, v: 0.54 }, // 4
	            { u: 0.61, v: 0.63 }, // 5
	            { u: 0.39, v: 0.60 }, // 6
	            { u: 0.54, v: 0.49 }  // 7
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2],
	            [2, 3],
	            [3, 4],
	            [4, 5],
	            [5, 6],
	            [6, 7]
	        ]
	    },

	    // PADRAO 4 - TEIA ANGULAR CONTROLADA
	    {
	        pontos: [
	            { u: 0.37, v: 0.37 }, // 0
	            { u: 0.50, v: 0.30 }, // 1
	            { u: 0.63, v: 0.38 }, // 2
	            { u: 0.56, v: 0.48 }, // 3
	            { u: 0.63, v: 0.61 }, // 4
	            { u: 0.45, v: 0.62 }, // 5
	            { u: 0.36, v: 0.51 }, // 6
	            { u: 0.50, v: 0.43 }, // 7
	            { u: 0.48, v: 0.56 }  // 8
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2],
	            [2, 3],
	            [3, 4],
	            [4, 5],
	            [5, 6],
	            [6, 7],
	            [7, 8]
	        ]
	    }

	);



    // ESCOLHER UM PADRAO ALEATORIO
    var indice = irandom(ds_list_size(itens) - 1);
    var padrao = itens[| indice];

    // COPIAR O PADRAO ESCOLHIDO E ATRIBUIR LETRAS
    var pontos_com_letras = [];
    var quantidade_pontos = array_length(padrao.pontos);

    var alfabeto = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

    // Evita repetir letras dentro do mesmo padrao.
    var letras_usadas = ds_list_create();

    for (var i = 0; i < quantidade_pontos; i++) {

        var letra = "";
        var repetida = true;

        while (repetida) {

            letra = string_char_at(
                alfabeto,
                irandom(string_length(alfabeto) - 1) + 1
            );

            repetida = (ds_list_find_index(letras_usadas, letra) != -1);
        }

        ds_list_add(letras_usadas, letra);

        pontos_com_letras[i] = {
            u: padrao.pontos[i].u,
            v: padrao.pontos[i].v,
            letra: letra
        };
    }

    ds_list_destroy(letras_usadas);

    // GABARITO CONTEM O PADRAO SORTEADO,
    // OS PONTOS COM LETRAS E AS CONEXOES.
    ds_list_add(gabarito, {
        indice: indice,
        pontos: pontos_com_letras,
        conexoes: padrao.conexoes
    });

    return [
        itens,
        gabarito
    ];
}

function scr_minigame_pocao() {

    var itens = ds_list_create();
    var gabarito = ds_list_create();

    // OS 8 ITENS DA POCAO
    ds_list_add(itens,
        spr_asas,
        spr_escorpiao,
        spr_olhos,
        spr_ovo,
        spr_peAranha,
        spr_penas,
        spr_rabo
        // ADICIONE AQUI O OITAVO SPRITE
    );

    // CRIAR UMA LISTA COM OS INDICES DISPONIVEIS
    var indices = ds_list_create();

    for (var i = 0; i < ds_list_size(itens); i++) {
        ds_list_add(indices, i);
    }

    // SORTEAR 4 ITENS DIFERENTES PARA O GABARITO
    repeat (4) {

        var sorteado = irandom(ds_list_size(indices) - 1);

        var indice_item = indices[| sorteado];

        ds_list_add(gabarito, itens[| indice_item]);

        // REMOVE O INDICE SORTEADO PARA NAO REPETIR
        ds_list_delete(indices, sorteado);
    }

    ds_list_destroy(indices);

    return [
        itens,
        gabarito
    ];
}