// ===== PALAVRA =====
palavra = "";          // palavra atribuída ao objeto
indice_char = 0;       // qual letra o jogador está digitando
ativo = false;         // se este objeto está sendo digitado
completo = false;      // se a palavra já foi concluída

palavras_comida = [
    "queijo",
    "gritar",
    "derreter",
    "morder",
    "fatiar"
];

var i = irandom(array_length(palavras_comida) - 1);
palavra = palavras_comida[i];


// ===== VISUAL =====
offset_y = -32;        // altura do texto acima do objeto

// ===== LOCAL =====
area_aprox = 16;
item_x = x;
item_y = y - area_aprox;