function scr_load_geral()
{
    ini_open("fases.sav");

    ds_list_clear(global.palavras.erradas);

    var texto = ini_read_string("Geral", "palavras_erradas", "");

    if (texto != "")
    {
        var lista = string_split(texto, "|");

        for (var i = 0; i < array_length(lista); i++)
        {
            ds_list_add(global.palavras.erradas, lista[i]);
        }
    }

    ini_close();

    //show_debug_message("Load feito (INI)!");
}