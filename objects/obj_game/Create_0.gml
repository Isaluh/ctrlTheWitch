show_debug_message("obj_game create")

// Lista completa de palavras
global.palavras_disponiveis = [
    "queijo",
    "gritar",
    "derreter",
    "morder",
    "fatiar"
];

// Lista de palavras em uso nos itens atualmente
global.palavras_em_uso = [];

// Lista de palavras erradas digitadas
global.palavras_erradas = [];

// Funções globais
global.pegar_palavra = function()
{
    if (array_length(global.palavras_disponiveis) == 0) return "";

    var livres = [];
    for (var i = 0; i < array_length(global.palavras_disponiveis); i++)
    {
        var p = global.palavras_disponiveis[i];
        if (!array_contains(global.palavras_em_uso, p))
        {
            array_push(livres, p);
        }
    }

    if (array_length(livres) == 0) return "";

    var palavra_escolhida = livres[irandom(array_length(livres)-1)];
    array_push(global.palavras_em_uso, palavra_escolhida);

    return palavra_escolhida;
};

// utilitários globais
global.array_index_of = function(arr, val)
{
    for (var i = 0; i < array_length(arr); i++)
        if (arr[i] == val) return i;
    return -1;
};

global.array_contains = function(arr, val)
{
    for (var i = 0; i < array_length(arr); i++)
        if (arr[i] == val) return true;
    return false;
};

global.array_remove = function(arr, idx)
{
    var new_arr = [];
    for (var i = 0; i < array_length(arr); i++)
        if (i != idx) array_push(new_arr, arr[i]);
    return new_arr;
};

enum TIPO_INTERACAO{
	ITEM,
	NPC
}

enum TIPO_ITEM {
    POCAO,
    FEITICO,
    VARINHA,
    AMULETO
}

enum TIPO_NPC{
	ARANHA,
	FANTASMA
}


global.inventario = ds_list_create();
global.inventario_aberto = false;
global.slot_selecionado = 0;