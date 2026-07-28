// Pega o primeiro inventário existente (o que você colocou na room)
base = instance_find(obj_inventario, 0);

atualizar_inventario()

function atualizar_inventario(){
	// Segurança: só continua se existir
	if (base != noone) {

	    // Cria os outros slots
	    for (var i = 1; i < global.slots; i++) {
        
	        var slot = instance_create_layer(
	            base.x + i * 66, // usa a posição do primeiro como base
	            base.y,
	            "inventario",
	            obj_inventario
	        );

	        slot.slot_index = i;

	        // Copia escala do original
	        slot.image_xscale = base.image_xscale;
	        slot.image_yscale = base.image_yscale;
	    }
	}
}