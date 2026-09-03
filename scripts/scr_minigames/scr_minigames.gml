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