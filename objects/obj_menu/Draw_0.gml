// Fundo escuro
draw_set_color(c_black);
draw_set_alpha(0.2);
draw_rectangle(0, 0, room_width, room_height, false);

draw_set_alpha(1);
draw_set_font(fnt_witch);


//var total = array_length(opcoes_menu);

//for (var i = 0; i < total; i++)
//{
//    var texto_visual = opcoes_menu[i];
//    var texto_digitavel = ds_list_find_value(opcoes_escrita, i);

//    var y_offset = 450 + (i * 40);
//    var len = string_length(global.digitado);

//    var x_base = 150;

//    // ===============================
//    // CASO: está correto parcialmente
//    // ===============================
//    if (string_copy(texto_digitavel, 1, len) == global.digitado)
//    {
//        // PARTE VERDE
//        var parte_verde = string_copy(texto_visual, 1, len);

//        scr_palavra_espacada(parte_verde, x_base, y_offset, c_lime);

//        // calcula posição final da parte verde
//        var x_continua = x_base + string_width(parte_verde) + (len * 2);

//        // PARTE BRANCA
//        scr_palavra_espacada(
//            string_copy(texto_visual, len + 1, string_length(texto_visual)),
//            x_continua,
//            y_offset,
//        );
//    }
//    else
//    {
//        // TEXTO NORMAL
//        scr_palavra_espacada(texto_visual, x_base, y_offset);
//    }
//}

var w = display_get_gui_width();
var h = display_get_gui_height();

for (var i = 0; i < array_length(opcoes_menu); i++)
    {
        var item = opcoes_menu[i];

        var texto = item.texto;
		var draw_x = item.x * w;
		var draw_y = item.y * h;


        var align = variable_struct_exists(item, "align") ? item.align : fa_center;
		var color = variable_struct_exists(item, "color") ? item.color : c_white;
        var spacing = variable_struct_exists(item, "spacing") ? item.spacing : 2;

        var eh_opcao = variable_struct_exists(item, "acao");

        // ===============================
        // TEXTO DIGITÁVEL
        // ===============================
        if (eh_opcao)
		{
			var alvo = item.acao;
			var len = string_length(global.digitado);

			var match = (string_copy(alvo, 1, len) == global.digitado);

			scr_palavra_espacada(
			    texto,
			    draw_x,
			    draw_y,
			    color,
			    align,
			    spacing,
			    match ? global.digitado : ""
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
    }