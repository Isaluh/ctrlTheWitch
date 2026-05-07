//dados para se criar fases

//function scr_criar_fase(_id, _dados)
//{
//    return {
//        id            : _id,
		
//		slots     : global.slots,
//        tempo     : _dados.tempo,
//		mana_objetivo : _dados.mana_objetivo,
		
//		npc_total               : _dados.npc_total,
//        npc_spawn_duplo_chance  : _dados.npc_spawn_duplo_chance,
		
//		itens_tipos   : _dados.itens_tipos,
//        npc_tipos     : _dados.npc_tipos,
//		melhorias_tipos : global.melhorias_tipos,
//    };
//}

function scr_criar_fase(_id, _dados)
{
    return {
        id : _id,

        tempo : _dados.tempo,
        mana_objetivo : _dados.mana_objetivo,

        npc_total : _dados.npc_total,
        npc_spawn_duplo_chance : _dados.npc_spawn_duplo_chance,

        itens_tipos : _dados.itens_tipos,
        npc_tipos : _dados.npc_tipos,
    };
}