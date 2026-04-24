function scr_palavra_espacada(_text, _x, _y, _color = noone, _align = noone, _spacing = noone, _digitado = "")
{
    if (_spacing == noone)
        _spacing = 2;
	
	if(_color == noone){
		_color = c_white
	}
	
	if(_align == noone){
		_align = fa_left
	}
	
	var largura_total = 0;

    // calcula largura total
    for (var i = 1; i <= string_length(_text); i++)
    {
        var letra = string_char_at(_text, i);
        largura_total += string_width(letra);

        if (i < string_length(_text))
            largura_total += _spacing;
    }

    // ajusta posição inicial baseado no alinhamento
    var x_atual = _x;

    if (_align == fa_center)
        x_atual -= largura_total * 0.5;
    else if (_align == fa_right)
        x_atual -= largura_total;

    var len = string_length(_digitado);

    for (var i = 1; i <= string_length(_text); i++)
    {
        var letra = string_char_at(_text, i);

        // 🔥 lógica de highlight
        if (i <= len && string_char_at(_text, i) == string_char_at(_digitado, i))
            draw_set_color(c_lime);
        else
            draw_set_color(_color);

        draw_text(x_atual, _y, letra);

        x_atual += string_width(letra) + _spacing;
    }
}