//dados para se criar fases

function scr_criar_fase(_id, _dados)
{
    return {
        id            : _id,
		
		mana_objetivo : _dados.mana_objetivo,
        tempo_max     : _dados.tempo,
        slots_max     : _dados.slots,
		
        npc_tipos     : _dados.npc_tipos,
        itens_tipos   : _dados.itens_tipos,
		melhorias_tipos : _dados.melhorias_tipos,
    };
}
