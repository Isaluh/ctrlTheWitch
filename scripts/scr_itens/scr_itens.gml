function scr_itens(_tipo)
{
    switch (_tipo)
    {
        case TIPO_ITEM.AMULETO:
            return { tipo: _tipo, sprite: spr_amuleto, valor: 22 };

        case TIPO_ITEM.CINZAS_DE_FENIX:
            return { tipo: _tipo, sprite: spr_cinzas, valor: 5 };

        case TIPO_ITEM.ESCAMAS_DE_DRAGAO:
            return { tipo: _tipo, sprite: spr_escama, valor: 8 };

        case TIPO_ITEM.FEITICO:
            return { tipo: _tipo, sprite: spr_feitico, valor: 30 };

        case TIPO_ITEM.FRASCO_DE_VIDRO:
            return { tipo: _tipo, sprite: spr_frasco, valor: 6 };

        case TIPO_ITEM.GRIMORIO:
            return { tipo: _tipo, sprite: spr_grimorio, valor: 15 };

        case TIPO_ITEM.LAGRIMA_DE_FADA:
            return { tipo: _tipo, sprite: spr_lagrima, valor: 10 };

        case TIPO_ITEM.POCAO:
            return { tipo: _tipo, sprite: spr_pocao, valor: 26 };

        case TIPO_ITEM.RAIZ_DE_MANDRAGORA:
            return { tipo: _tipo, sprite: spr_raiz, valor: 4 };

        case TIPO_ITEM.RUNAS_GRAVADAS_EM_PEDRA:
            return { tipo: _tipo, sprite: spr_runa, valor: 12 };

        case TIPO_ITEM.VARINHA:
            return { tipo: _tipo, sprite: spr_varinha, valor: 24 };

        case TIPO_ITEM.VELA_RITUALISTICA:
            return { tipo: _tipo, sprite: spr_vela, valor: 7 };
    }

    //show_debug_message("Item inválido: " + string(_tipo));
    return undefined;
}

function scr_itens_extras(_tipo)
{
    switch (_tipo)
    {
        case TIPO_EXTRA_ITEM.SACO:
            return { tipo: _tipo, sprite: spr_saco, valor: 1 };
		case TIPO_EXTRA_ITEM.CALDEIRAO:
            return { tipo: _tipo, sprite: spr_caldeirao, valor: 0 };
    }

    //show_debug_message("Item inválido: " + string(_tipo));
    return undefined;
}