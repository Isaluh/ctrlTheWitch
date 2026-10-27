function scr_get_spr_item(_tipo)
{
    switch (_tipo)
    {
        case TIPO_ITEM.VELA_RITUALISTICA:        return spr_vela;
        case TIPO_ITEM.ESCAMAS_DE_DRAGAO:        return spr_escama;
        case TIPO_ITEM.FRASCO_DE_VIDRO:          return spr_frasco;
        case TIPO_ITEM.RAIZ_DE_MANDRAGORA:       return spr_raiz;
        case TIPO_ITEM.GRIMORIO:                 return spr_grimorio;
        case TIPO_ITEM.CINZAS_DE_FENIX:          return spr_cinzas;
        case TIPO_ITEM.RUNAS_GRAVADAS_EM_PEDRA:  return spr_runa;
        case TIPO_ITEM.LAGRIMA_DE_FADA:          return spr_lagrima;
        case TIPO_ITEM.AMULETO:                  return spr_amuleto;
        case TIPO_ITEM.VARINHA:                  return spr_varinha;
        case TIPO_ITEM.FEITICO:                  return spr_feitico;
        case TIPO_ITEM.POCAO:                    return spr_pocao;
    }

    return -1;
}

function scr_get_spr_item_extra(_tipo)
{
    switch (_tipo)
    {
		case TIPO_EXTRA_ITEM.SACO:               return spr_saco;
		case TIPO_EXTRA_ITEM.CALDEIRAO:          return spr_caldeirao;
    }

    return -1;
}