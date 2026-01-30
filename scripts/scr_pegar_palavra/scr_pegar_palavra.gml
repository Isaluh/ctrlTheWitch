function scr_pegar_palavra()
{
    // se não tiver palavras disponíveis, retorna vazio
    if (ds_list_size(global.palavras.disponiveis) == 0) return "";

    // lista de palavras livres (não em uso)
    var livres = ds_list_create();

    for (var i = 0; i < ds_list_size(global.palavras.disponiveis); i++)
    {
        var p = global.palavras.disponiveis[| i];
        if (ds_list_find_index(global.palavras.em_uso, p) == -1)
        {
            ds_list_add(livres, p);
        }
    }

    // se não tiver nenhuma livre
    if (ds_list_size(livres) == 0) {
        ds_list_destroy(livres);
        return "";
    }

    // escolhe aleatoriamente
    var idx = irandom(ds_list_size(livres) - 1);
    var palavra_escolhida = livres[| idx];

    // remove da lista de disponíveis e adiciona em uso
    var idx_disp = ds_list_find_index(global.palavras.disponiveis, palavra_escolhida);
    ds_list_delete(global.palavras.disponiveis, idx_disp);
    ds_list_add(global.palavras.em_uso, palavra_escolhida);

    ds_list_destroy(livres);
    return palavra_escolhida;
}
