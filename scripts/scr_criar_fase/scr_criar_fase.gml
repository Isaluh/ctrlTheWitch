//dados para se criar fases

function scr_criar_fase(_id, _dados)
{
    return {
        id            : _id,
		
		slots     : _dados.slots,
        tempo     : _dados.tempo,
		mana_objetivo : _dados.mana_objetivo,
		
		itens_tipos   : _dados.itens_tipos,
        npc_tipos     : _dados.npc_tipos,
		melhorias_tipos : _dados.melhorias_tipos,
    };
}