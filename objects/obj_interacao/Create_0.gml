area_aprox = 50
area_x = x
area_y = y
completo = false

function atualizar_visibilidade_itens()
{
	show_debug_message("vendo visibilidade de itens")
    var fase = global.fases[global.fase_atual];
    visivel = array_contains(fase.itens_tipos, variante);
	
	if (visivel)
    {
		show_debug_message(variante)
		palavra.texto = scr_pegar_palavra();
		palavra.visivel = visivel;
		palavra.bloqueada = false
    }
}
