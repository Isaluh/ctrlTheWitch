function scr_dados_fases()
{
    global.fases = [];

    // ===== FASE 1 =====
    global.fases[0] = scr_criar_fase(1, {
		slots            : 2, //tirar
		tempo            : 240,
		mana_objetivo    : 15,
		itens_tipos      : [TIPO_ITEM.VELA_RITUALISTICA, TIPO_ITEM.ESCAMAS_DE_DRAGAO],
        npc_tipos        : [TIPO_NPC.FRANKENSTEIN],
        melhorias_tipos  : [] //tirar
    });

    // ===== FASES 2 ATÉ 10 =====
    for (var i = 1; i < 10; i++)
    {
        var fase_anterior = global.fases[i - 1];

        // define o que entra de novo nessa fase
		var novos_itens = [];
        var novos_npcs = [];
        var novas_melhorias = []; //tirar

        switch (i)
        {
            case 1:
				novos_itens = [TIPO_ITEM.FRASCO_DE_VIDRO, TIPO_ITEM.RAIZ_DE_MANDRAGORA]
				novos_npcs = [TIPO_NPC.FANTASMA]
            break;

            case 2:
				novos_itens = [TIPO_ITEM.GRIMORIO, TIPO_ITEM.CINZAS_DE_FENIX]
				novos_npcs = [TIPO_NPC.ZOMBIE]
            break;

            case 3:
				novos_itens = [TIPO_ITEM.RUNAS_GRAVADAS_EM_PEDRA, TIPO_ITEM.LAGRIMA_DE_FADA]
				novos_npcs = [TIPO_NPC.ARANHA, TIPO_NPC.HUMANO_ENTREGADOR]
            break;
			
			case 4:
				novos_itens = [TIPO_ITEM.AMULETO]
				novos_npcs = [TIPO_NPC.GATO]
            break;

            case 5:
				novos_itens = [TIPO_ITEM.VARINHA]
				novos_npcs = [TIPO_NPC.ARANHA, TIPO_NPC.LOBISOMEM]
            break;

            case 6:
				novos_itens = [TIPO_ITEM.FEITICO]
				novos_npcs = [TIPO_NPC.ELFO, TIPO_NPC.FADA]
            break;
			
			case 7:
				novos_itens = [TIPO_ITEM.POCAO]
				novos_npcs = [TIPO_NPC.VAMPIRO]
            break;

            case 8:
				novos_itens = []
				novos_npcs = [TIPO_NPC.DEMONIO]
            break;
        }

        global.fases[i] = scr_criar_fase(i + 1, {
			slots           : fase_anterior.slots, //tirar
			tempo           : fase_anterior.tempo,
			mana_objetivo   : fase_anterior.mana_objetivo + 10,
			itens_tipos     : juntar_arrays(fase_anterior.itens_tipos, novos_itens),
            npc_tipos       : juntar_arrays(fase_anterior.npc_tipos, novos_npcs),
            melhorias_tipos : juntar_arrays(fase_anterior.melhorias_tipos, novas_melhorias) //tirar
        });
    }

    // ===== FASE BÔNUS =====
    global.fase_bonus = scr_criar_fase(11, {
		slots           : 2, //tirar
		tempo           : 240,
		mana_objetivo   : 999,
		itens_tipos     : global.fases[9].itens_tipos,
        npc_tipos       : global.fases[9].npc_tipos,
        melhorias_tipos : global.fases[9].melhorias_tipos //tirar
    });
}

function juntar_arrays(_a, _b)
{
    var r = [];
    array_copy(r, 0, _a, 0, array_length(_a));
    array_copy(r, array_length(_a), _b, 0, array_length(_b));
    return r;
}

