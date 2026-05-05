// Fundo escuro
lista = noone
draw_set_font(global.fonte);

if(global.estado_atual_jogo == ESTADO_JOGO.MENU){
	draw_set_color(c_black);
	draw_set_alpha(0.2);
	draw_rectangle(0, 0, room_width, room_height, false);

	draw_set_alpha(1);

	lista = info_menu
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
		
		var align = variable_struct_exists(item, "align") ? item.align : fa_center;
		var rotacao = variable_struct_exists(item, "rotacao") ? item.rotacao : 0;
	    var color = variable_struct_exists(item, "color") ? item.color : c_white;
	    var spacing = variable_struct_exists(item, "spacing") ? item.spacing : 2;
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

			scr_palavra_espacada(
			    texto,
			    draw_x,
			    draw_y,
			    color,
			    align,
			    spacing,
			    match ? global.digitado : "",
				bloqueada,
				rotacao
			);
		}
		else
		{
			scr_palavra_espacada(
			    texto,
			    draw_x,
			    draw_y,
			    color,
			    align,
			    spacing
			);
		}
		draw_set_alpha(1);
    }