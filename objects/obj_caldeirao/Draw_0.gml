event_inherited();

if (possivel_pegar) {
    var _aviso_x = x + sprite_width / 2 - 4;
    var _aviso_y = y + sprite_height / 2 - 50;
	
    draw_sprite_ext(spr_aviso, 0, _aviso_x, _aviso_y, 0.08, 0.08, 0, c_white, 1);
}