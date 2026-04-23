function scr_palavra_espacada(_text, _x, _y, _spacing = -1, _color = noone)
{
    if (_spacing < 0)
        _spacing = 2;
	
	if(_color == noone){
		_color = c_white
	}

    var x_atual = _x;

    for (var i = 1; i <= string_length(_text); i++)
    {
        var letra = string_char_at(_text, i);

        // cor por letra (seguro)
        draw_set_color(_color);

        draw_text(x_atual, _y, letra);

        x_atual += string_width(letra) + _spacing;
    }
}