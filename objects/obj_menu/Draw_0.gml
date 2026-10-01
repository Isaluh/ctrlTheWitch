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

if (global.estado_atual_jogo == ESTADO_JOGO.MENU_CREDITOS)
{
    lista = info_menu_creditos;
}

if (global.estado_atual_jogo == ESTADO_JOGO.MENU_GUIA)
{
    if (guia_pagina == 1)
    {
        lista = info_menu_guia_1;
    }
    else
    {
        switch (guia_submenu)
        {
            // Menu principal da segunda aba
            case 0:
                lista = info_menu_guia_2;
            break;

            // Personagens
            case 1:
                lista = info_guia_personagens;
            break;

            // Personagens especiais
            case 2:
                lista = info_guia_personagens_especiais;
            break;

            // Itens
            case 3:
                lista = info_guia_itens;
            break;

            // Itens especiais
            case 4:
                lista = info_guia_itens_especiais;
            break;
        }
    }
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
	// =====================================================
// CONTEÚDO DO GUIA - PÁGINA DIREITA
// =====================================================

if (global.estado_atual_jogo == ESTADO_JOGO.MENU_GUIA)
{
    if (guia_titulo_atual != "")
    {
        // =============================================
        // TÍTULO
        // =============================================

        scr_gerar_fonte(
            guia_titulo_atual,
            w * 0.55,
            h * 0.20,
            TIPO_FONTE.SUBTITULO,
            c_black,
            fa_left
        );


        // =============================================
        // CONTEÚDO
        // =============================================

        if (guia_conteudo_atual != "")
        {
            draw_set_font(global.fonte);

            draw_set_color(c_black);
            draw_set_alpha(1);

            draw_set_halign(fa_left);
            draw_set_valign(fa_top);

            draw_text_ext(
                w * 0.55,
                h * 0.28,
                guia_conteudo_atual,
                24,
                w * 0.33
            );
        }


        // Restaurar
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}
// =====================================================
// ENTER - CRÉDITOS
// =====================================================

if (global.estado_atual_jogo == ESTADO_JOGO.MENU_CREDITOS)
{
    var w = display_get_gui_width();
    var h = display_get_gui_height();

    // Fade suave entre 0.25 e 1
    var alpha_enter = 0.625 + sin(current_time / 500) * 0.375;

    draw_sprite_ext(
        spr_enter,
        0,
        w * 0.93, 
        h * 0.90,
        0.08,
        0.08,
        0,
        c_white,
        alpha_enter
    );
}