area_aprox = 50
area_x = x
area_y = y
completo = false
em_fila = false
tamanho_sobreposicao_bancada = 15

function atualizar_visibilidade_itens()
{
	//show_debug_message("vendo visibilidade de itens")
    var fase = global.fases[global.fase_atual];

    visivel = array_contains(fase.itens_tipos, variante);
	
	if (visivel)
    {
		//show_debug_message("item visivel: " + string(variante))
		palavra.texto = scr_pegar_palavra();
		palavra.visivel = visivel;
		palavra.bloqueada = false
    }
}

function atualizar_visibilidade_itens_extra()
{
	//show_debug_message("vendo visibilidade de itens extra")
    var fase = global.fases[global.fase_atual];
	
	visivel = array_contains(fase.itens_extras_tipos, variante);
	
	if (visivel)
    {
		//show_debug_message("item extra visivel: " + string(variante))
		palavra.texto = scr_pegar_palavra();
		palavra.visivel = visivel;
		palavra.bloqueada = false
		if(variante == TIPO_EXTRA_ITEM.CALDEIRAO) palavra.bloqueada = true
    }
}

function verificar_melhoria(_tipo)
{
    return array_contains(global.melhorias_tipos, _tipo);
}