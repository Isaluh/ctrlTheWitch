//if (!visivel) exit;

draw_self();

if(palavra.visivel) {
	var y_txt = y + -100;
	var txt_x = x - string_width(palavra.texto) / 2;


	draw_text(txt_x, y_txt, palavra.texto);
}
