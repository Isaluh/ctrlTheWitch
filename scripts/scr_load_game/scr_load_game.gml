function scr_load_game(fasecarregar)
{
    ini_open("fases.sav");

    // ===== FASE =====
    var fase_str = string(fasecarregar+1);

    while (string_length(fase_str) < 2)
    {
        fase_str = "0" + fase_str;
    }

    var sec = "Fase" + fase_str;

    var dadosFase = {
        mana_pego: ini_read_real(sec, "mana_pego", 0),
        tempo_correndo: ini_read_real(sec, "tempo_correndo", 0),
        wpm: ini_read_real(sec, "wpm", 0),
        precisao: ini_read_real(sec, "precisao", 0),
        palavras_completadas: ini_read_real(sec, "palavras_completadas", 0),
        palavras_erradas: ini_read_real(sec, "palavras_erradas", 0),
        npc_restantes: ini_read_real(sec, "npc_restantes", 0),
        fase_completa: ini_read_real(sec, "fase_completa", false)
    };

    ini_close();

    show_debug_message("Load feito (INI)!");

    return dadosFase;
}