if (ehAssento && other.paradaPai = noone) {
    with (obj_parada_multipla) {
        if (idMesa == other.idMesaPai) {
            other.paradaPai = id;
            array_push(subParadas, other.id);
        }
    }
}