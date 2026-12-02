function estado() constructor
{
//Iniciando o estado
static inicia = function() {};
//Rodando o estado
static roda = function() {};
//Finalizando o estado
static finaliza = function() {};
}

//Funções para controlar a maquina de estados
//Iniciando o estado
function inicia_estado(_estado)
{
	//Salvando o estado
	estado_atual = _estado;
	
	//Iniciando o estado atual
	estado_atual.inicia();
}

//Rodando o estado
function roda_estado()
{
	estado_atual.roda();
}

//Trocando de estado
function troca_estado(_estado)
{
	//Finalizando o estado atual
	estado_atual.finaliza();
	
	//Rodando o proximo estado
	estado_atual = _estado;
	
	//Iniciando o proximo estado
	estado_atual.inicia();
}


//Definindo sprite
function define_sprite(_dir, _right, _left, _up, _down)
{
    switch (_dir)
    {
        case 0: return _right;
        case 1: return _up;
        case 2: return _left;
        case 3: return _down;
    }

    return _down;
}