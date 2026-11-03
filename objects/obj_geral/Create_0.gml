// valores padrão
global.fonte = fnt_primaria;
global.volume_geral = 80;
global.volume_musica = 50;
global.volume_sfx = 80;

audio_id = noone;
musica_atual = noone;
estado_audio = "esperando"; // "tocando", "fadeout"
delay_reinicio = 30; // frames
alarm[0] = delay_reinicio;

global.estado_atual_jogo = ESTADO_JOGO.MENU;
global.fase_maxima = 0
global.fase_atual = 0;

global.mana_compra = 0;
global.slots = 2;
global.compra = false;

global.fases = [];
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
    "assombrar",
	"maldição",
	"encanto",
	"ritual",
	"energia",
	"aura",
	"runa",
	"símbolo",
	"magia",
	"portal",
	"oráculo",
	"calma",
    "silêncio",
    "sombra",
    "luz",
    "trevas",
    "noite",
    "lua",
    "estrela",
    "céu",
    "vento",
    "chuva",
    "neblina",
    "névoa",
    "tempestade",
    "faísca",
    "fumaça",
    "cinzas",
    "chama",
    "gelo",
    "raio",
    "pedra",
    "terra",
    "madeira",
    "floresta",
    "bosque",
    "caverna",
    "rio",
    "lago",
    "montanha",
    "jardim",
	"esperança",
    "mistério",
    "segredo",
    "destino",
    "equilíbrio",
    "harmonia",
    "memória",
    "sonho",
    "desejo",
    "fortuna",
    "sorte",
    "azar",
    "coragem",
    "sabedoria",
    "paciência",
    "curiosidade",
    "confiança",
    "verdade",
    "eco"
);

global.pegar_palavra = scr_pegar_palavra;
global.interacao_foco = noone;
global.melhorias_tipos = []
global.inventario = ds_list_create();
global.paciencia_base = 200;
global.minigame_atual = noone
global.saco_ativo = noone;
global.info_minigame = ds_list_create()
global.gorjeta = false

// tenta carregar save
if (file_exists("ajustes.sav")) {

    ini_open("ajustes.sav");

    var nome_fonte = ini_read_string("Config", "fonte", "fnt_primaria");
    global.volume_geral = ini_read_real("Config", "volume_geral", global.volume_geral);
    global.volume_musica = ini_read_real("Config", "volume_musica", global.volume_musica);
    global.volume_sfx = ini_read_real("Config", "volume_sfx", global.volume_sfx);

    ini_close();
	
    // converter fonte
    if (nome_fonte == "fnt_primaria") global.fonte = fnt_primaria;
    if (nome_fonte == "fnt_secundaria") global.fonte = fnt_secundaria;
}

// =====================
// Carrega PROGRESSO
// =====================
if (file_exists("fases.sav"))
{
    ini_open("fases.sav");

    global.fase_maxima = ini_read_real("Geral", "fase_maxima", 0);
    global.fase_atual  = global.fase_maxima;

    global.mana_compra = ini_read_real("Geral", "mana_compra", 0);
    global.slots       = ini_read_real("Geral", "slots", 2);
	
	// Carrega melhorias compradas
	var melhorias_salvas = ini_read_string("Geral", "melhorias", "");

	if (melhorias_salvas != "")
	{
	    var lista = string_split(melhorias_salvas, "|");

	    for (var i = 0; i < array_length(lista); i++)
	    {
	        array_push(global.melhorias_tipos, real(lista[i]));
	    }
	}

    ini_close();

    // Carrega palavras erradas
    scr_load_geral()
}

// carrega dados
scr_dados_fases();
scr_regras_npc();