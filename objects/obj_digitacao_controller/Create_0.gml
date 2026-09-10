global.digitado = "";
global.alvo = noone;
global.palavras_validas = ds_list_create();

caps_ativo = (caps_lock_ativo() == 1);

stats = {
    iniciou : false,
    tempo_inicio : 0,

    teclas_corretas : 0,
    teclas_erradas : 0,
    total_teclas : 0,

    caracteres_corretos : 0,

    wpms : ds_list_create(),
    precisao : 100,
};