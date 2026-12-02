draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(alfa);

// Calcula o desvio do tremor
var _tx = random_range(-tremor, tremor);
var _ty = random_range(-tremor, tremor);

// Sombra preta com tremor
draw_text_transformed_color(x + 2 + _tx, y + 2 + _ty, texto, escala, escala, 0, c_black, c_black, c_black, c_black, alfa);

// Texto principal com tremor e a cor selecionada
draw_text_transformed_color(x + _tx, y + _ty, texto, escala, escala, 0, cor, cor, cor, cor, alfa);

draw_set_alpha(1);
