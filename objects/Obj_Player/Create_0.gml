#region Estados

estado_idle = new estado();
estado_walk = new estado();

#endregion


#region Estado Idle

estado_idle.inicia = function()
{
    sprite_index = define_sprite(
        dir,
        idle_right,
        idle_left,
        idle_up,
        idle
    );

    image_index = 0;
}

estado_idle.roda = function()
{
    if (cima || baixo || esquerda || direita)
    {
        troca_estado(estado_walk);
    }
}

#endregion


#region Estado Walk

estado_walk.inicia = function()
{
    image_index = 0;
}

estado_walk.roda = function()
{
    // Escolhe sprite correto

    var _novo_sprite = define_sprite(
        dir,
        walk_right,
        walk_left,
        walk_up,
        walk_down
    );

    // Só troca se necessário

    if (sprite_index != _novo_sprite)
    {
        sprite_index = _novo_sprite;
        image_index = 0;
    }

    // Volta para idle quando parar

    if (hveloc == 0 && vveloc == 0)
    {
        troca_estado(estado_idle);
    }
}

#endregion


#region Variáveis de Direção

direita = false;
esquerda = false;
cima = false;
baixo = false;

#endregion


#region Variáveis de Movimento

hveloc = 0;
vveloc = 0;

veloc = 1.5;

#endregion


#region Variáveis de Controle

// 0 = direita
// 1 = cima
// 2 = esquerda
// 3 = baixo

dir = 3;

#endregion


#region Configurações

// Pixel art sem suavização

gpu_set_texfilter(false);

#endregion


#region Máquina de Estados

inicia_estado(estado_idle);

#endregion

//Pegando os controles
if (MOBILE)
{
virtual_key_add(228, 668, 64, 64, ord("D")); // Direita
virtual_key_add(36, 668, 64, 64, ord("A")); // Esquerda
virtual_key_add(132, 572, 64, 64, ord("W")); // Cima
virtual_key_add(132, 668, 64, 64, ord("S")); // Baixo
}