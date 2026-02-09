function scr_dados_fases()
{
    global.fases = [];

    // ===== FASE 1 =====
    global.fases[0] = scr_criar_fase(1, {
		slots            : 2,
		tempo            : 240,
		mana_objetivo    : 15,
		itens_tipos      : [TIPO_ITEM.FEITICO],
        npc_tipos        : [TIPO_NPC.GATO, TIPO_NPC.ZOMBIE],
        melhorias_tipos  : [] 
    });

    // ===== FASES 2 ATÉ 10 =====
    for (var i = 1; i < 10; i++)
    {
        var fase_anterior = global.fases[i - 1];

        // define o que entra de novo nessa fase
        var novos_npcs = [];
        var novos_itens = [];
        var novas_melhorias = [];

        switch (i)
        {
            case 1:
            break;

            case 2:
            break;

            case 3:
            break;
        }

        global.fases[i] = scr_criar_fase(i + 1, {
			slots           : fase_anterior.slots,
			tempo           : fase_anterior.tempo,
			mana_objetivo   : fase_anterior.mana_objetivo + 10,
			itens_tipos     : juntar_arrays(fase_anterior.itens_tipos, novos_itens),
            npc_tipos       : juntar_arrays(fase_anterior.npc_tipos, novos_npcs),
            melhorias_tipos : juntar_arrays(fase_anterior.melhorias_tipos, novas_melhorias)
        });
    }

    // ===== FASE BÔNUS =====
    global.fase_bonus = scr_criar_fase(11, {
		slots           : 2,
		tempo           : 240,
		mana_objetivo   : 999,
		itens_tipos     : global.fases[9].itens_tipos,
        npc_tipos       : global.fases[9].npc_tipos,
        melhorias_tipos : global.fases[9].melhorias_tipos
    });
}

function juntar_arrays(_a, _b)
{
    var r = [];
    array_copy(r, 0, _a, 0, array_length(_a));
    array_copy(r, array_length(_a), _b, 0, array_length(_b));
    return r;
}

