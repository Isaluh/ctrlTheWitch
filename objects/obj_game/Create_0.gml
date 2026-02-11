//Estado do jogo
global.estado_jogo = {
	menu: true,
    cutscene : false,
	inicio_fase : false,
    fase : false,
	fim_fase : false,
	pause : false,
    minigame : false,
	compra   : false
};

// Fases
global.fases = [];
global.fase_atual = noone;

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
global.interacao_foco = noone;
global.slots = 2
global.melhorias_tipos = []
global.mana_compra = 0

// Inventario
global.inventario = ds_list_create();

// carrega dados
scr_dados_fases();
scr_regras_npc();

// inicia jogo
scr_iniciar_fase(0);
