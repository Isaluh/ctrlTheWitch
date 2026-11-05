function scr_pegar_palavra()
{
    var disp = global.palavras.disponiveis;
    var uso  = global.palavras.em_uso;
    var err  = global.palavras.erradas;

    // FASE BÔNUS
    if (global.fase_atual == 10)
    {
        // Limpa duplicadas apenas uma vez
        if (!global.bonus_lista_limpa)
        {
            for (var i = ds_list_size(disp) - 1; i >= 0; i--)
            {
                var palavra = disp[| i];

                if (ds_list_find_index(err, palavra) != -1)
                {
                    ds_list_delete(disp, i);
                }
            }

            global.bonus_lista_limpa = true;
        }

        // Prioridade para palavras erradas
        if (ds_list_size(err) > 0)
        {
            var idx = irandom(ds_list_size(err) - 1);
            var p = err[| idx];

            ds_list_delete(err, idx);
            ds_list_add(uso, p);

            return p;
        }
    }

    // Usa disponíveis quando erradas acabar
    if (ds_list_size(disp) == 0) return "";

    var tentativas = ds_list_size(disp);

    repeat (tentativas)
    {
        var idx = irandom(ds_list_size(disp) - 1);
        var p = disp[| idx];

        if (ds_list_find_index(uso, p) == -1)
        {
            ds_list_delete(disp, idx);
            ds_list_add(uso, p);

            return p;
        }
    }

    return "";
}