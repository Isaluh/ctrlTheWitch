// palavra
//palavra_final = scr_pegar_palavra();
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
    var lista;

    if (item_data.tipo == TIPO_INTERACAO.ITEM)
        lista = fase.itens_tipos;
    else
        lista = fase.npc_tipos;

    item_data.visivel = array_contains(lista, item_data.id);

    if (item_data.tipo == TIPO_INTERACAO.ITEM)
    {
        item_data.palavra.visivel = item_data.visivel;

        if (item_data.visivel)
            palavra_final = scr_pegar_palavra();
    }
	
	if (item_data.tipo == TIPO_INTERACAO.NPC && item_data.visivel)
    {
        if (!variable_instance_exists(id, "palavra_final"))
            palavra_final = scr_pegar_palavra();

        // aplica regra do NPC
        var regra = global.regras_npc[item_data.id];
        if (is_undefined(regra)) regra = global.regra_padrao;
        palavra_final = regra.modificar_palavra(palavra_final);
    }
}
