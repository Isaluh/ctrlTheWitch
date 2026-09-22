area_aprox = 50
area_x = x
area_y = y
completo = false
em_fila = false
original_depth = depth

show_debug_message("DEPTH DE OBJ_INTERACAO: " + string(original_depth))

function atualizar_visibilidade_itens()
{
	show_debug_message("vendo visibilidade de itens")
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
	show_debug_message("vendo visibilidade de itens extra")
    var fase = global.fases[global.fase_atual];
	
	visivel = array_contains(fase.itens_extras_tipos, variante);
	
	if (visivel)
    {
		//show_debug_message("item extra visivel: " + string(variante))
		palavra.texto = scr_pegar_palavra();
		palavra.visivel = visivel;
		palavra.bloqueada = false
    }
}