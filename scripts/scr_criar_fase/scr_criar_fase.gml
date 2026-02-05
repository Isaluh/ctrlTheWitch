//dados para se criar fases

function scr_criar_fase(_id, _dados)
{
    return {
        id            : _id,
        npc_tipos     : _dados.npc_tipos,
        itens_tipos   : _dados.itens_tipos,
        mana_objetivo : _dados.mana_objetivo,
        tempo_max     : _dados.tempo_max,
        slots_max     : _dados.slots_max,

        concluida     : false,
        melhor_tempo  : -1,
        mana_final    : 0
    };
}
