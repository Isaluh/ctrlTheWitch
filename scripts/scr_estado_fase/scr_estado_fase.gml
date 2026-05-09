function scr_estado_fase(_fase_dados)
{
    return {
        fase_dados : _fase_dados,

        mana_pego : 0,
        tempo_correndo : 0,

        wpm : 0,
        precisao : 100,

        palavras_completadas : 0,
        palavras_erradas : 0,

        npc_restantes : _fase_dados.npc_total,
		
		spawn_encerrado: false,

        fase_completa : false
    };
}
