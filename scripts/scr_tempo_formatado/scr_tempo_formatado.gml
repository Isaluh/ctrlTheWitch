function scr_tempo_formatado(_tempo) {
    var tempo_int = floor(_tempo);
    var minutos = tempo_int div 60;
    var segundos = tempo_int mod 60;

    var min_str = string(minutos);
    if (string_length(min_str) < 2) min_str = "0" + min_str;

    var seg_str = string(segundos);
    if (string_length(seg_str) < 2) seg_str = "0" + seg_str;

    return min_str + ":" + seg_str;
}