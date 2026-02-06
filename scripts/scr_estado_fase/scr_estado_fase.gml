function scr_estado_fase(_fase_dados)
{
    return {
        fase_dados : _fase_dados,

        // HUD runtime
        mana_atual : 0,
        tempo_restante : _fase_dados.tempo_max,

        // Performance
        palavras_erradas : [],
        mana_compras : 0, // 0 a 3

        concluida : false
    };
}
