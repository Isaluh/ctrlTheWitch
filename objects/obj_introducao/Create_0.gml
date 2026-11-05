if (file_exists("ajustes.sav")) {

    ini_open("ajustes.sav");

    var nome_fonte = ini_read_string("Config", "fonte", "fnt_primaria");

    ini_close();
	
    // converter fonte
    if (nome_fonte == "fnt_primaria") global.fonte = fnt_primaria;
    if (nome_fonte == "fnt_secundaria") global.fonte = fnt_secundaria;
}
else{
	global.fonte = fnt_primaria;
}

info_introducao = ds_list_create();

ds_list_add(info_introducao,

    {
        desenho: "spr_logo",
        x: 0.5,
        y: 0.22,
    },

    {
        texto: "Desenvolvido como Trabalho de Conclusão de Curso (TCC),",
        x: 0.5,
        y: 0.40,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Ctrl The Witch é um jogo educacional criado para estimular",
        x: 0.5,
        y: 0.45,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "e aprimorar habilidades de digitação de forma divertida e interativa.",
        x: 0.5,
        y: 0.50,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "Assuma o papel de uma bruxa comerciante, atenda criaturas mágicas,",
        x: 0.5,
        y: 0.60,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },

    {
        texto: "prepare itens e enfrente desafios usando o teclado.",
        x: 0.5,
        y: 0.65,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    },
	
	{
        texto: "Recomendamos ler primeiramente o \"Guia\" antes de inciar a gameplay.",
        x: 0.5,
        y: 0.75,
        align: fa_center,
        variacao: TIPO_FONTE.SUBTITULO
    }

);


tempo_intro = 0;
intervalo_letra = 0.04;
espera_final = 3.0;
quantidade_letras = 0;

for (var i = 0; i < ds_list_size(info_introducao); i++)
{
    var item = info_introducao[| i];

    if (variable_struct_exists(item, "texto"))
    {
        quantidade_letras += string_length(item.texto);
    }
}

tempo_fim_escrita = max(
    0,
    (quantidade_letras - 1) * intervalo_letra
);

tempo_total_intro = tempo_fim_escrita + espera_final;

letras_som_processadas = 0;
som_final_tocado = false;