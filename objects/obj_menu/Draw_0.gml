// Fundo escuro
lista = info_menu
draw_set_font(global.fonte);

if(global.estado_atual_jogo == ESTADO_JOGO.MENU){
	draw_set_color(c_black);
	draw_set_alpha(0.1);
	draw_rectangle(0, 0, room_width, room_height, false);

	draw_set_alpha(1);

	lista = info_menu
	
	if(apagar_progresso == true){
		lista = info_jogo_progresso
		
		var w = display_get_gui_width();
	    var h = display_get_gui_height();
	    var cx = w * 0.5;
	    var cy = h * 0.5;

	    // Fundo escuro
	    draw_set_alpha(0.6);
	    draw_set_color(c_black);
	    draw_rectangle(0, 0, w, h, false);
	    draw_set_alpha(1);

	    // Sprite
	    var scale = 0.5; 
			draw_sprite_ext(spr_tela_info_fase, 0, cx, cy, scale, scale, 0, c_white, 1);
		}
}

if(global.estado_atual_jogo == ESTADO_JOGO.MENU_FASES){
	lista = info_menu_fases
}

if(global.estado_atual_jogo == ESTADO_JOGO.MENU_AJUSTES){
	lista = info_menu_ajustes
}

var w = display_get_gui_width();
var h = display_get_gui_height();

for (var i = 0; i < ds_list_size(lista); i++)
    {
        var item = lista[| i];

        var texto = item.texto;
		var draw_x = item.x * w;
		var draw_y = item.y * h;
		
		var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
		var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
	    var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
	    var eh_opcao = variable_struct_exists(item, "acao");

	    draw_set_alpha(bloqueada ? 0.7 : 1);
		
		if(variable_struct_exists(item, "desenho") && visivel){
			escala = 0.07
			//if(string_pos("seta", sprite_get_name(item.desenho)) > 0) escala = 0.07;
			draw_sprite_ext(item.desenho, 0, draw_x, draw_y, escala, escala, 0, c_white, 1);
		}

        // ===============================
        // TEXTO DIGITÁVEL
        // ===============================
        if (eh_opcao && visivel)
		{
			var alvo = item.acao;
			var len = string_length(global.digitado);

			var match = (string_pos(global.digitado, alvo) > 0);
			if(variable_struct_exists(item, "color")) show_debug_message("cor: " + string(item.color))
			scr_gerar_fonte(
			    texto,
			    draw_x,
			    draw_y,
				variacao,
				variable_struct_exists(item, "color") ? item.color : c_white,
				variable_struct_exists(item, "align") ? item.align : fa_center,
				variable_struct_exists(item, "acao") ? item.acao : "",
			    match ? global.digitado : "",
				bloqueada
			);
		}
		else
		{
			scr_gerar_fonte(
			    texto,
			    draw_x,
			    draw_y,
			    variacao,
				variable_struct_exists(item, "color") ? item.color : c_white,
				variable_struct_exists(item, "align") ? item.align : fa_center
			);
		}
		draw_set_alpha(1);
    }