// Antes, limpa slots existentes (se necessário)
with (obj_inventario) {
    instance_destroy();
}

// Cria os slots com base no slots_max da fase atual
for (var i = 0; i < global.slots; i++) {
    var slot = instance_create_layer(32 + i * 60, 32, "inventario", obj_inventario);
    slot.slot_index = i;
}
