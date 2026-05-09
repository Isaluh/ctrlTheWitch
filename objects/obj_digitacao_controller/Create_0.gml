global.digitado = "";
global.alvo = noone;
global.palavras_validas = ds_list_create();

caps_ativo = false;

stats = {
    iniciou : false,
    tempo_inicio : 0,

    teclas_corretas : 0,
    teclas_erradas : 0,
    total_teclas : 0,

    caracteres_corretos : 0,

    wpm : 0,
    precisao : 100,
	
	tempo_digitando : 0,
    ultimo_input : 0
};