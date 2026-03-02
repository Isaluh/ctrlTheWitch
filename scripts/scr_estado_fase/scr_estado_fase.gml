function scr_estado_fase(_fase_dados)
{
    return {
        fase_dados : _fase_dados,
		
		mana_pego : 0,
		tempo_correndo : 0,
        palavras_erradas : 0,
		quantidade_palavras_usadas : 0,
		quantidade_vendas : 0,
		quantidade_clientes_atendidos : 0,
		wpm : 0,
		precisao : 0,
		fase_completa : false,
		npc_restantes : _fase_dados.npc_total,
    };
}
