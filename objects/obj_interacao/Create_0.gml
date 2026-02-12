// palavra
palavra_final = noone;
completo = false;

// altura do texto acima do objeto
offset_y = -50;

//local item / npc
area_aprox = 70;
item_x = x;
item_y = y;

function atualizar_visibilidade_por_fase()
{
    var fase = global.fases[global.fase_atual];

    // ==============================
    // ITEM
    // ==============================
    if (item_data.tipo == TIPO_INTERACAO.ITEM)
    {
        var ativo = array_contains(fase.itens_tipos, item_data.id);
        item_data.visivel = ativo;
        item_data.palavra.visivel = ativo;

        if (ativo)
        {
            // só pega palavra se ainda não tiver
            if (palavra_final == noone)
                palavra_final = scr_pegar_palavra();
        }
        else
        {
            palavra_final = noone;
        }
    }

    // ==============================
    // NPC
    // ==============================
    else if (item_data.tipo == TIPO_INTERACAO.NPC)
    {
        var ativo = array_contains(fase.npc_tipos, item_data.id);
        item_data.visivel = ativo;

        if (ativo)
        {
            // pega palavra base
            if (palavra_final == noone)
                palavra_final = scr_pegar_palavra();

            // pega regra do npc
            var regra = global.regra_padrao;

            if (variable_global_exists("regras_npc"))
            {
                if (array_length(global.regras_npc) > item_data.id)
                {
                    if (is_struct(global.regras_npc[item_data.id]))
                        regra = global.regras_npc[item_data.id];
                }
            }

            // aplica modificação
            palavra_final = regra.modificar_palavra(palavra_final);
			area_aprox = 120
        }
        else
        {
            palavra_final = noone;
        }
    }
}

