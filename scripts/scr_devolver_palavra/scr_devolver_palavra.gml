function scr_devolver_palavra(p)
{
    if (p == "" || is_undefined(p)) return;

    var disp = global.palavras.disponiveis;
    var uso  = global.palavras.em_uso;

    var idx = ds_list_find_index(uso, p);

    if (idx != -1)
    {
        ds_list_delete(uso, idx);
        ds_list_add(disp, p);
    }
}