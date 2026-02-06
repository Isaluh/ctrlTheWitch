function scr_dados_fases()
{
    global.fases[0] = scr_criar_fase(1, {
        npc_tipos     : [TIPO_NPC.GATO, TIPO_NPC.ZOMBIE],
        itens_tipos   : [TIPO_ITEM.FEITICO],
		melhorias_tipos : [],
        mana_objetivo : 15,
        tempo     : 240,
        slots     : 2
    });

    global.fases[1] = scr_criar_fase(2, {
        npc_tipos     : [TIPO_NPC.FANTASMA, TIPO_NPC.VAMPIRO],
        itens_tipos   : [TIPO_ITEM.FEITICO, TIPO_ITEM.AMULETO],
		melhorias_tipos : [],
        mana_objetivo : 25,
        tempo     : 240,
        slots     : 2
    });
}
