grid = mp_grid_create(
    0,
    0,
    room_width div 16,
    room_height div 16,
    16,
    16
);

mp_grid_add_instances(grid, obj_colisao, false);

// path atual
caminho = path_add();

// alvo atual
alvo = noone;

// estado
seguindo = false;