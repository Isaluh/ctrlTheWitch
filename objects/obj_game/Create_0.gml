// Palavras
global.palavras = {};
global.palavras.disponiveis = ds_list_create();
global.palavras.em_uso      = ds_list_create();
global.palavras.erradas    = ds_list_create();

ds_list_add(global.palavras.disponiveis,
    "queijo",
    "gritar",
    "derreter",
    "morder",
    "fatiar",
    "tomate",
    "cozinhar",
    "assustar",
    "cortar",
    "misturar",
    "poção",
    "varinha",
    "amuleto",
    "brilhar",
    "voar",
    "saltar",
    "correr",
    "pular",
    "mágica",
    "assombrar"
);

global.pegar_palavra = scr_pegar_palavra;

// Inventario
global.inventario = ds_list_create();

//Estado do jogo
global.fases = [];
global.fase_atual = noone; //1
global.slots_max = 2;

global.mana = 0;
global.mana_max = 0;

global.estado_jogo = {
    cutscene : false,
    fase : true,
    minigame : false,
	compra   : false
};

global.interacao_foco = noone;

// carrega dados
scr_dados_fases();
scr_regras_npc();

// inicia jogo
scr_iniciar_fase(0);
