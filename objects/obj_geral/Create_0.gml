	// valores padrão
global.fonte = fnt_witch;
global.volume_geral = 80;
global.volume_musica = 50;
global.volume_sfx = 80;

audio_id = noone;
estado_audio = "esperando"; // "tocando", "fadeout"
delay_reinicio = 30; // frames
alarm[0] = delay_reinicio;

global.estado_atual_jogo = ESTADO_JOGO.MENU;
global.fase_maxima = 0
global.fase_atual = 0;

// tenta carregar save
if (file_exists("ajustes.sav")) {

    ini_open("ajustes.sav");

    var nome_fonte = ini_read_string("Config", "fonte", "fnt_witch");
    global.volume_geral = ini_read_real("Config", "volume_geral", global.volume_geral);
    global.volume_musica = ini_read_real("Config", "volume_musica", global.volume_musica);
    global.volume_sfx = ini_read_real("Config", "volume_sfx", global.volume_sfx);
	global.fase_maxima = ini_read_real("Config", "fase_maxima", global.fase_maxima);

    ini_close();

	global.fase_atual = global.fase_maxima
	
    // converter fonte
    if (nome_fonte == "fnt_witch") global.fonte = fnt_witch;
    if (nome_fonte == "fnt_textos") global.fonte = fnt_textos;
}