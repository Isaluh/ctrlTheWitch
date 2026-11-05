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

global.bonus_lista_limpa = false;

ds_list_add(global.palavras.disponiveis,
    "queijo",
    "gritar",
    "morder",
    "fatiar",
    "tomate",
    "cortar",
    "poção",
    "runa",
    "brilho",
    "voar",
    "saltar",
    "correr",
    "pular",
    "magia",
    "ritual",
    "energia",
    "aura",
    "portal",
    "calma",
    "sombra",
    "trevas",
    "noite",
    "lua",
    "estrela",
    "céu",
    "vento",
    "chuva",
    "névoa",
    "faísca",
    "fumaça",
    "cinzas",
    "chama",
    "gelo",
    "raio",
    "pedra",
    "terra",
    "rio",
    "lago",
    "bosque",
    "jardim",
    "sonho",
    "desejo",
    "azar",
    "eco",
    "medo",
    "amor",
    "ódio",
    "raiva",
    "riso",
    "pranto",
    "vida",
    "morte",
    "alma",
    "corpo",
    "mente",
    "força",
    "poder",
    "fúria",
    "paz",
    "caos",
    "ordem",
    "tempo",
    "espaço",
    "mundo",
    "reino",
    "torre",
    "dragão",
    "bruxa",
    "mago",
    "fada",
    "elfo",
    "anão",
    "ogro",
    "troll",
    "anjo",
    "deus",
    "herói",
    "vilão",
    "espada",
    "escudo",
    "adaga",
    "arco",
    "flecha",
    "lança",
    "cajado",
    "elmo",
    "coroa",
    "anel",
    "chave",
    "baú",
    "ouro",
    "prata",
    "ferro",
    "cobre",
    "rubi",
    "pérola",
    "areia",
    "folha",
    "raiz",
    "flor",
    "fruto",
    "galho",
    "musgo",
    "erva",
    "veneno",
    "cura",
    "sangue",
    "ferida",
    "febre",
    "fome",
    "sede",
    "sono",
    "grito",
    "canto",
    "dança",
    "jogo",
    "luta",
    "duelo",
    "guerra",
    "fuga",
    "caça",
    "pesca",
    "trilha",
    "ponte",
    "janela",
    "muro",
    "cela",
    "cripta",
    "túmulo",
    "altar",
    "templo",
    "segredo",
    "destino",
    "verdade",
    "saber",
    "pensar",
    "sentir",
    "olhar",
    "ouvir",
    "tocar",
    "beijar",
    "amar",
    "odiar",
    "temer",
    "fugir",
    "lutar",
    "vencer",
    "perder",
    "ganhar",
    "criar",
    "curar",
    "sumir",
    "surgir",
    "crescer",
    "cair",
    "subir",
    "descer",
    "abrir",
    "fechar",
    "apagar",
    "fundir",
    "mover",
    "parar",
    "girar",
    "rodar",
    "nadar",
    "escalar",
    "revelar",
    "fogo",
    "neve",
    "mar",
    "onda",
    "praia",
    "ilha",
    "costa",
    "vale",
    "monte",
    "gruta",
    "campo",
    "pântano",
    "selva",
    "deserto",
    "vulcão",
    "nuvem",
    "bruma",
    "orvalho",
    "trovão",
    "relâmpago",
    "furor",
    "horror",
    "pavor",
    "terror",
    "susto",
    "risco",
    "sorte",
    "glória",
    "honra",
    "trama",
    "farsa",
    "enigma",
    "lenda",
    "mito",
    "conto",
    "fábula",
    "poema",
    "verso",
    "rima",
    "letra",
    "som",
    "voz",
    "nota",
    "ritmo",
    "festa",
    "baile",
    "brinde",
    "banho",
    "calor",
    "frio",
    "ardor",
    "gosto",
    "sabor",
    "doce",
    "amargo",
    "ácido"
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