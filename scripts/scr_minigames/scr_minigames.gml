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

    // PADROES DE FEITICO
    // u e v sao coordenadas normalizadas (0 a 1).
    // As conexoes ligam os indices dos pontos, comecando em 0.

    ds_list_add(itens,

	    // PADRAO 1 - ZIGUE-ZAGUE
	    {
	        pontos: [
	            { u: 0.38, v: 0.34 },
	            { u: 0.38, v: 0.58 },
	            { u: 0.49, v: 0.58 },
	            { u: 0.63, v: 0.38 }
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2],
	            [2, 3]
	        ]
	    },

	    // PADRAO 2 - TRIANGULO ABERTO
	    {
	        pontos: [
	            { u: 0.50, v: 0.32 },
	            { u: 0.62, v: 0.60 },
	            { u: 0.38, v: 0.60 }
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2]
	        ]
	    },

	    // PADRAO 3 - RAIO
	    {
	        pontos: [
	            { u: 0.38, v: 0.35 },
	            { u: 0.48, v: 0.44 },
	            { u: 0.44, v: 0.59 },
	            { u: 0.56, v: 0.49 },
	            { u: 0.63, v: 0.35 }
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2],
	            [2, 3],
	            [3, 4]
	        ]
	    },

	    // PADRAO 4 - ONDULACAO ANGULAR
	    {
	        pontos: [
	            { u: 0.37, v: 0.48 },
	            { u: 0.43, v: 0.38 },
	            { u: 0.50, v: 0.55 },
	            { u: 0.57, v: 0.38 },
	            { u: 0.63, v: 0.48 }
	        ],
	        conexoes: [
	            [0, 1],
	            [1, 2],
	            [2, 3],
	            [3, 4]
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