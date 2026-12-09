#region Entrada

direita  = keyboard_check(ord("D"));
esquerda = keyboard_check(ord("A"));
cima     = keyboard_check(ord("W"));
baixo    = keyboard_check(ord("S"));

#endregion


#region Movimento Horizontal

hveloc = (direita - esquerda) * veloc;

if place_meeting(x + hveloc, y, Obj_Parede)
{
    while (!place_meeting(x + sign(hveloc), y, Obj_Parede))
    {
        x += sign(hveloc);
    }

    hveloc = 0;
}

x += hveloc;

#endregion


#region Movimento Vertical

vveloc = (baixo - cima) * veloc;

if place_meeting(x, y + vveloc, Obj_Parede)
{
    while (!place_meeting(x, y + sign(vveloc), Obj_Parede))
    {
        y += sign(vveloc);
    }

    vveloc = 0;
}

y += vveloc;

#endregion


#region Direção

// 0 = direita
// 1 = cima
// 2 = esquerda
// 3 = baixo

if (hveloc > 0)
    dir = 0;
else if (vveloc < 0)
    dir = 1;
else if (hveloc < 0)
    dir = 2;
else if (vveloc > 0)
    dir = 3;

#endregion


#region Máquina de Estados

roda_estado();

#endregion


#region Limite da Cena

x = clamp(x, sprite_width / 2, room_width - sprite_width / 2);
y = clamp(y, sprite_height, room_height);

#endregion


#region Profundidade

depth = -y;

#endregion