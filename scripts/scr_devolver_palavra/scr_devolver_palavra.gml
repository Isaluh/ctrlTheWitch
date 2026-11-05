function scr_devolver_palavra(p)
{
    if (p == "" || is_undefined(p)) return;

    var disp = global.palavras.disponiveis;
    var uso  = global.palavras.em_uso;
    var err  = global.palavras.erradas;

    var idx = ds_list_find_index(uso, p);

    if (idx != -1)
    {
        ds_list_delete(uso, idx);

        // Se já está na lista de erradas, não devolve
        if (ds_list_find_index(err, p) != -1)
            return;

        // Evita duplicar nas disponíveis
        if (ds_list_find_index(disp, p) == -1)
            ds_list_add(disp, p);
    }
}