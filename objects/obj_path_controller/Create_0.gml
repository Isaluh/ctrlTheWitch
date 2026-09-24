grid = mp_grid_create(
    0,
    0,
    room_width div 16,
    room_height div 16,
    16,
    16
);

mp_grid_add_instances(grid, obj_colisao, false);

//end_x = noone;
//end_y = noone;