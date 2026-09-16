var estado = global.estado_atual_jogo;

if (estado == ESTADO_JOGO.INICIO_FASE 
|| estado == ESTADO_JOGO.FIM_FASE 
|| estado == ESTADO_JOGO.PAUSE)
{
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

    draw_set_font(fnt_primaria);

    // ===============================
    // ESCOLHER LAYOUT
    // ===============================
    var lista_info;

    if (estado == ESTADO_JOGO.INICIO_FASE)
        lista_info = info_inicio_fase;
    else if (estado == ESTADO_JOGO.FIM_FASE)
        lista_info = info_fim_fase;
    else if (estado == ESTADO_JOGO.PAUSE)
        lista_info = info_pause_fase;

    // ===============================
    // DESENHAR ELEMENTOS
    // ===============================
    for (var i = 0; i < ds_list_size(lista_info); i++)
    {
        var item = lista_info[| i];

        var texto = item.texto;
        var draw_x = item.x * w;
        var draw_y = item.y * h;

		var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
        var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
        var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
        var eh_opcao = variable_struct_exists(item, "acao");

        draw_set_alpha(bloqueada ? 0.7 : 1);

        // ===============================
        // DESENHOS ESPECIAIS (ex: barra)
        // ===============================
        if (variable_struct_exists(item, "desenho") && visivel)
        {
			var objetivo = global.fases[global.fase_atual].mana_objetivo;
			var mana;
            if (item.desenho == "obj_mana")
            {	   
				if (global.estado_fase.mana_pego == 0)
				    mana = clamp(mana_visual, 0, objetivo);
				else
				    mana = clamp(global.estado_fase.mana_pego, 0, objetivo);

				// Ícone
				var escala = 0.12;

				draw_sprite_ext(
				    spr_mana_obj,
				    0,
				    draw_x,
				    draw_y,
				    escala,
				    escala,
				    0,
				    c_white,
				    1
				);
				
				scr_gerar_fonte(
	                string(mana) + "/" + string(objetivo),
	                draw_x + 12,
	                draw_y - 10,
					TIPO_FONTE.SUBTITULO,
					c_black
	            );
            }
			else if(item.desenho == "obj_mana_cortados"){
				
				// ===============================
				// Metas de recompensa
				// ===============================
				var espacamento = 60;

				var metas = [
				    ceil(objetivo / 3),
				    ceil(objetivo * 2 / 3),
				    objetivo
				];

				for (var o = 0; o < 3; o++)
				{
				    var xx = (draw_x + (o - 1) * espacamento) - 10;
				    var atingiu = mana >= metas[o];

				    draw_sprite_ext(
				        spr_mana,
				        0,
				        xx,
				        draw_y,
				        0.11,
				        0.11,
				        0,
				        c_white,
				        1
				    );

				    scr_gerar_fonte(
				        string(metas[o]),
				        xx + 26,
				        draw_y - 10,
				        TIPO_FONTE.SUBTITULO,
				        c_black,
				        fa_center,
						"",
						"",
						!atingiu
				    );
				}
			}
        }
		
		

        // ===============================
        // TEXTO / OPÇÕES
        // ===============================
        if (eh_opcao && visivel)
        {
            var alvo = item.acao;
            var match = (string_pos(global.digitado, alvo) > 0);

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
        else if (visivel)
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

    // reset
    draw_set_color(c_white);
    draw_set_halign(fa_left);
}

if (estado == ESTADO_JOGO.COMPRA)
{
	var w = display_get_gui_width();
    var h = display_get_gui_height();

    // Fundo escuro
    draw_set_alpha(0.2);
    draw_set_color(c_black);
    draw_rectangle(0, 0, w, h, false);

    var lista_info = info_compra_fase;

    // ===============================
    // DESENHAR ELEMENTOS
    // ===============================
    for (var i = 0; i < ds_list_size(lista_info); i++)
    {
        var item = lista_info[| i];

        var texto = item.texto;
        var draw_x = item.x * w;
        var draw_y = item.y * h;

		var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
		var color = variable_struct_exists(item, "color") ? item.color : c_black;
        var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
        var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
        var eh_opcao = variable_struct_exists(item, "acao");

        draw_set_alpha(bloqueada ? 0.7 : 1);
		
		if (variable_struct_exists(item, "desenho") && visivel)
        {
            if (item.desenho == "mana" && texto != "")
            {	   
				draw_set_font(fnt_primaria);

		        // ===============================
		        // POSIÇÃO DO FIM DO TEXTO
		        // ===============================

		        var largura_texto = string_width(texto);

		        // Como o texto está centralizado
		        var fim_texto = draw_x + largura_texto * 0.5;

		        // ===============================
		        // SPRITE
		        // ===============================

		        var escala_mana = 0.09;
		        var sprite_w = sprite_get_width(spr_mana) * escala_mana;

		        var espacamento = 15;

		        var mana_x =
		            fim_texto +
		            espacamento +
		            sprite_w * 0.5;

		        var mana_y = draw_y + 4;

		        draw_sprite_ext(
		            spr_mana,
		            0,
		            mana_x,
		            mana_y + 2,
		            escala_mana,
		            escala_mana,
		            0,
		            c_white,
		            1
		        );

		        // ===============================
		        // FECHAMENTO ]
		        // ===============================

		        var fecha_x =
		            mana_x +
		            sprite_w * 0.5 +
		            espacamento;

		        draw_set_color(c_white);
		        draw_text(
		            fecha_x - 10,
		            draw_y,
		            "]"
		        );
			}
			else if (item.desenho == "obj_mana")
			{	   
			    // ===============================
			    // Ícone
			    // ===============================
			    var escala = 0.12;

			    var sprite_w = sprite_get_width(spr_mana_obj) * escala;
			    var sprite_h = sprite_get_height(spr_mana_obj) * escala;

			    var padding = 4;
			    var raio = 6;

			    // ===============================
			    // FUNDO ARREDONDADO
			    // ===============================
			    draw_set_color(make_color_rgb(206, 177, 163));
			    draw_set_alpha(1);

			    draw_roundrect(
			        draw_x - sprite_w * 0.5 - padding,
			        draw_y - sprite_h * 0.5 - padding,
			        draw_x + sprite_w * 0.5 + padding,
			        draw_y + sprite_h * 0.5 + padding,
			        false
			    );

			    // ===============================
			    // SPRITE
			    // ===============================
			    draw_set_color(c_white);

			    draw_sprite_ext(
			        spr_mana_obj,
			        0,
			        draw_x,
			        draw_y,
			        escala,
			        escala,
			        0,
			        c_white,
			        1
			    );

			    // ===============================
			    // VALOR
			    // ===============================
			    scr_gerar_fonte(
			        global.mana_compra,
			        draw_x + 12,
			        draw_y - 10,
			        TIPO_FONTE.SUBTITULO,
			        c_black
			    );
			}

		}

        // ===============================
        // TEXTO / OPÇÕES
        // ===============================
        if (eh_opcao && visivel)
        {
            var alvo = item.acao;
            var match = (string_pos(global.digitado, alvo) > 0);

            scr_gerar_fonte(
                texto,
                draw_x,
                draw_y,
				variacao,
				color,
				fa_center,
				variable_struct_exists(item, "acao") ? item.acao : "",
                match ? global.digitado : "",
                bloqueada
            );
        }
        else if (visivel)
        {
            scr_gerar_fonte(
                texto,
                draw_x,
                draw_y,
				variacao,
				color
            );
        }

        draw_set_alpha(1);
    }

    // reset
    draw_set_color(c_white);
    draw_set_halign(fa_left);
	
	if (janela_melhoria != noone)
	{
		var cx = w * 0.5;
		var cy = h * 0.5;
		
		draw_set_alpha(0.5);
	    draw_set_color(c_black);
	    draw_rectangle(0, 0, w, h, false);
	
		// Sprite
		var scale = 0.5; 
		draw_sprite_ext(spr_tela_info_fase, 0, cx, cy, scale, scale, 0, c_white, 1);

		draw_set_font(fnt_primaria);
		draw_set_valign(fa_middle);

		// ===============================
		// ESCOLHER LAYOUT
		// ===============================
		var lista_info2 = info_item_compra

		// ===============================
		// DESENHAR ELEMENTOS
		// ===============================
		for (var i = 0; i < ds_list_size(lista_info2); i++)
		{
			var item = lista_info2[| i];

			var texto = item.texto;
			var draw_x = item.x * w;
			var draw_y = item.y * h;

			var variacao = variable_struct_exists(item, "variacao") ? item.variacao : TIPO_FONTE.ACAO;
			var visivel = variable_struct_exists(item, "visivel") ? item.visivel : true;
			var bloqueada = variable_struct_exists(item, "bloqueada") ? item.bloqueada : false;
			var eh_opcao = variable_struct_exists(item, "acao");

			draw_set_alpha(bloqueada ? 0.7 : 1);
			
			if (variable_struct_exists(item, "desenho") && visivel)
			{
				var xx = item.x * display_get_gui_width();
				var yy = item.y * display_get_gui_height();

				switch (item.desenho)
				{
				    case "mana":
				        draw_sprite_ext(
				            spr_mana,
				            0,
				            xx,
				            yy,
				            0.11, 0.11,      // escala x/y
				            0,         // rotação
				            c_white,
				            1          // alpha
				        );
				        break;
				}
			}

			// ===============================
			// TEXTO / OPÇÕES
			// ===============================
			if (eh_opcao && visivel)
			{
			    var alvo = item.acao;
			    var match = (string_pos(global.digitado, alvo) > 0);

			    scr_gerar_fonte(
			        texto,
			        draw_x,
			        draw_y,
					variacao,
					variable_struct_exists(item, "color") ? item.color : c_white,
					fa_center,
					variable_struct_exists(item, "acao") ? item.acao : "",
			        match ? global.digitado : "",
			        bloqueada
			    );
			}
			else if (visivel)
			{
			    scr_gerar_fonte(
			        texto,
			        draw_x,
			        draw_y,
					variacao,
					variable_struct_exists(item, "color") ? item.color : c_white
			    );
			}

			draw_set_alpha(1);
		}

		// reset
		draw_set_color(c_white);
		draw_set_halign(fa_left);
	}
}


// ===== VELA DE TEMPO =====

if (estado != ESTADO_JOGO.FASE && estado != ESTADO_JOGO.MINIGAME) exit;


// ==============================
// TEMPO
// ==============================

var tempo_total = global.fases[global.fase_atual].tempo;
var tempo_passado = global.estado_fase.tempo_correndo;
var tempo_restante = max(0, tempo_total - tempo_passado);

var texto_tempo = scr_tempo_formatado(tempo_restante);

var proporcao = 1;

if (tempo_total > 0)
{
    proporcao = clamp(
        (tempo_total - tempo_passado) / tempo_total,
        0,
        1
    );
}


// ==============================
// POSIÇÃO / ESCALA
// ==============================

var vela_x = -22;
var vela_y = 220;

var escala = 0.22;


// Tamanho original da sprite
var sprite_w = sprite_get_width(spr_vela_tempo);
var sprite_h = sprite_get_height(spr_vela_tempo);


// ==============================
// PARTES DA VELA
// ==============================

// Ajuste esses valores para sua sprite
var top_h = 400;
var bottom_h = 210;

var meio_h = sprite_h - top_h - bottom_h;


// ==============================
// ALTURAS VISUAIS
// ==============================

var top_tela = top_h * escala;
var bottom_tela = bottom_h * escala;
var meio_tela = meio_h * escala;


// Quanto do meio ainda existe
var meio_atual = meio_tela * proporcao;


// ==============================
// TOP
// ==============================

// O TOP DESCE conforme o tempo passa
var top_y = vela_y + (meio_tela - meio_atual);


draw_sprite_part_ext(
    spr_vela_tempo,
    0,

    0,
    0,
    sprite_w,
    top_h,

    vela_x,
    top_y,

    escala,
    escala,

    c_white,
    1
);


// ==============================
// MEIO
// ==============================

if (meio_atual > 0)
{
    var meio_source_h = meio_h * proporcao;

    draw_sprite_part_ext(
        spr_vela_tempo,
        0,

        0,
        top_h,
        sprite_w,
        meio_source_h,

        vela_x,
        top_y + top_tela,

        escala,
        escala,

        c_white,
        1
    );
}


// ==============================
// BOTTOM
// ==============================

// O BOTTOM NÃO SE MOVE

draw_sprite_part_ext(
    spr_vela_tempo,
    0,

    0,
    top_h + meio_h,
    sprite_w,
    bottom_h,

    vela_x,
    vela_y + top_tela + meio_tela,

    escala,
    escala,

    c_white,
    1
);


// ==============================
// TEXTO
// ==============================

draw_set_font(fnt_primaria);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_text(
    (vela_x + (sprite_w * escala) * 0.5) - 6,
    vela_y + (sprite_h * escala) - 35,
    texto_tempo
);


// ========================================
// BARRA DE MANA
// ========================================

escala = 0.2;

var largura_sprite = sprite_get_width(spr_mana_barra) * escala; 
var altura_sprite = sprite_get_height(spr_mana_barra) * escala;

var largura = largura_sprite - 85;
var altura = altura_sprite - 60;

// RESET
draw_set_color(c_white);

// Centro da tela
var centro_x = display_get_gui_width() * 0.82;

var x1 = (centro_x - largura * 0.5) + 22;
var y1 = 32;

var x2 = x1 + largura;
var y2 = y1 + altura;


// ========================================
// MANA
// ========================================

var objetivo = global.fases[global.fase_atual].mana_objetivo;
var mana = clamp(mana_visual, 0, objetivo)

var largura_preenchida = (mana / objetivo) * largura;


// ========================================
// FUNDO DA BARRA
// ========================================

var cor_fundo = make_color_rgb(15, 25, 55);
var cor_barra = make_color_rgb(70, 210, 255);

draw_set_color(cor_fundo);

draw_roundrect(
    x1,
    y1 + 3,
    x2,
    y2,
    false
);


// ========================================
// PREENCHIMENTO DA MANA
// ========================================

draw_set_color(cor_barra);

draw_roundrect(
    x1,
    y1 + 3,
    x1 + largura_preenchida,
    y2,
    false
);


// ========================================
// SPRITE DA MOLDURA
// ========================================

draw_set_color(c_white);

draw_sprite_ext(
    spr_mana_barra,
    0,
    centro_x,
    y1 + altura * 0.5,
    escala,
    escala,
    0,
    c_white,
    1
);


// ========================================
// DIVISÕES
// ========================================

var divisao_largura = largura / 3;

for (var i = 1; i < 3; i++)
{
    var xx = x1 + divisao_largura * i;
    var valor = round((objetivo / 3) * i);

    if (mana >= valor)
        draw_set_color(c_black);
    else
        draw_set_color(c_white);

    draw_line(
        xx,
        y1 + 3,
        xx,
        y2
    );
}

// ========================================
// NÚMEROS ANTES DAS DIVISÕES
// ========================================

draw_set_halign(fa_right);
draw_set_valign(fa_middle);

for (var i = 1; i <= 3; i++)
{
    var xx = x1 + divisao_largura * i;
    var valor = round((objetivo / 3) * i);

    var texto_x = xx - 8;
    var texto_y = (y1 + altura * 0.5) + 2;

    // ========================================
    // MANA ATINGIU O VALOR
    // ========================================

    if (mana >= valor)
    {
        // Contorno branco
        draw_set_color(c_black);

        draw_text(
            texto_x,
            texto_y,
            string(valor)
        );
    }
    
    else
    {
        draw_set_color(c_white);

        draw_text(
            texto_x,
            texto_y,
            string(valor)
        );
    }
}


// ========================================
// RESET
// ========================================

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);



// ---------------

// GRID
//var grid_size = 32;

//draw_set_alpha(0.25);
//draw_set_color(c_white);

//for (var xx = 0; xx < room_width; xx += grid_size) {
//    draw_line(xx, 0, xx, room_height);
//}

//for (var yy = 0; yy < room_height; yy += grid_size) {
//    draw_line(0, yy, room_width, yy);
//}


//// COLLISORS
//draw_set_alpha(0.4);
//draw_set_color(c_red);

//with (obj_colisao) {
//    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
//}

//draw_set_alpha(1);
