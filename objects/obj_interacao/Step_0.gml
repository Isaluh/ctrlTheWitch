// reação apenas
if (completo)
{
    if (instance_exists(obj_player))
    {
        obj_player.adicionar_alvo(id);
    }
    completo = false;
}

function atualizar_visibilidade_por_fase()
{
    var fase = global.fases[global.fase_atual];

    if (item_data.tipo != TIPO_INTERACAO.ITEM)
        return;

    var ativo = array_contains(fase.itens_tipos, item_data.id);

    item_data.visivel = ativo;

    if (ativo)
    {
        if (palavra_final == noone)
        {
            palavra_final = scr_pegar_palavra();
        }
    }
    else
    {
        palavra_final = noone;
    }
}
