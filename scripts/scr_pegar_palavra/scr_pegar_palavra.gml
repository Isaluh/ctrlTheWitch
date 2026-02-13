function scr_pegar_palavra()
{
    var disp = global.palavras.disponiveis;
    var uso  = global.palavras.em_uso;

    if (ds_list_size(disp) == 0) return "";

    var tentativas = ds_list_size(disp);

    repeat (tentativas)
    {
        var idx = irandom(ds_list_size(disp) - 1);
        var p = disp[| idx];

        if (ds_list_find_index(uso, p) == -1)
        {
			//show_debug_message(p)
            ds_list_delete(disp, idx);
            ds_list_add(uso, p);
            return p;
        }
    }

    return "";
}
