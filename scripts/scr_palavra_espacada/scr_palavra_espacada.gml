function scr_palavra_espacada(
    _text,
    _x,
    _y,
    _color = c_white,
    _align = fa_center,
    _spacing = 2,
    _digitado = "",
    _bloqueada = false,
    _rotacao = 0
)
{
    var largura_total = 0;

    for (var i = 1; i <= string_length(_text); i++)
    {
        var letra = string_char_at(_text, i);
        largura_total += string_width(letra);

        if (i < string_length(_text))
            largura_total += _spacing;
    }

    var x_atual = _x;

    if (_align == fa_center)
        x_atual -= largura_total * 0.5;
    else if (_align == fa_right)
        x_atual -= largura_total;

    var len = string_length(_digitado);

    var x_inicio = x_atual;
    var x_fim = x_atual;

    var cos_r = dcos(_rotacao);
    var sin_r = dsin(_rotacao);

    for (var i = 1; i <= string_length(_text); i++)
    {
        var letra = string_char_at(_text, i);
        var largura = string_width(letra);

        // posição rotacionada
        var dx = x_atual - _x;
        var dy = 0;

        var rx = _x + dx * cos_r - dy * sin_r;
        var ry = _y + dx * sin_r + dy * cos_r;

        // highlight
		var pos = string_pos(_digitado, _text);
        if (pos > 0 &&
		    i >= pos &&
		    i < pos + len &&
		    !_bloqueada)
			
            draw_set_color(c_lime);
        else
            draw_set_color(_color);

        draw_text(rx, ry, letra);

        x_fim = rx + largura;

        x_atual += largura + _spacing;
    }

    // ===============================
    // 🔒 RISCO ROTACIONADO
    // ===============================
    if (_bloqueada)
    {
        draw_set_color(_color);

        var y_offset = string_height(_text) * 0.5;

        // início da linha
        var dx1 = x_inicio - _x;
        var dy1 = y_offset;

        var x1 = _x + dx1 * cos_r - dy1 * sin_r;
        var y1 = _y + dx1 * sin_r + dy1 * cos_r;

        // fim da linha
        var dx2 = (x_inicio + largura_total) - _x;
        var dy2 = y_offset;

        var x2 = _x + dx2 * cos_r - dy2 * sin_r;
        var y2 = _y + dx2 * sin_r + dy2 * cos_r;

        draw_line(x1, y1, x2, y2);
    }
}