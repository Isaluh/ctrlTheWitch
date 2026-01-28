// Tamanho das células
cell = 32;

// Cria o grid do tamanho da room
grid = mp_grid_create(
    0, 0,
    room_width div cell,
    room_height div cell,
    cell,
    cell
);

// Marca as instâncias de colisão
mp_grid_add_instances(grid, obj_colisao, false);
