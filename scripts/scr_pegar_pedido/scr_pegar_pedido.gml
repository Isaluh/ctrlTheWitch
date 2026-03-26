function scr_pegar_pedido(_fase_index, _min_itens, _max_itens)
{
    var fase = global.fases[_fase_index];
    var itens_disponiveis = fase.itens_tipos;

    var pedido = [];

    if (array_length(itens_disponiveis) <= 0) {
        return pedido;
    }

    // quantidade aleatória de itens no pedido
    var qtd = irandom_range(_min_itens, _max_itens);

    for (var i = 0; i < qtd; i++)
    {
        var tipo_sorteado = itens_disponiveis[irandom(array_length(itens_disponiveis) - 1)];

        // 🔥 cria o item completo
        var item = scr_itens(tipo_sorteado);

        array_push(pedido, item);
    }

    return pedido;
}