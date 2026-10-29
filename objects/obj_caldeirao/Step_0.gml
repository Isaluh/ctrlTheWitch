event_inherited();

if (em_tempo && obj_pocao.palavra.bloqueada == false)
{
    obj_pocao.palavra.bloqueada = true
} else if(!em_tempo && obj_pocao.palavra.bloqueada == true && possivel_pegar = false){
	obj_pocao.palavra.bloqueada = false
	em_tempo = false
	palavra.bloqueada = true
}