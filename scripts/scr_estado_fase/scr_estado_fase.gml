function scr_estado_fase(_fase_dados)
{
    return {
        fase_dados : _fase_dados,
		
		mana_pego : 0,
        mana_compra : 0,
		fase_completa : false,
        palavras_erradas : [],
		quantidade_palavras_usadas : 0
    };
}
