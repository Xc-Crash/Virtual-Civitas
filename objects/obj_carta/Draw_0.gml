// =====================================================
// 1. SOMBRA
// =====================================================

draw_sprite_ext(
    sprite_index,
    image_index,
    x + current_shadow_offset,
    y + current_shadow_offset,
    current_scale,
    current_scale,
    current_angle,
    c_black,
    0.3
);


// =====================================================
// 2. CARTA
// =====================================================

draw_sprite_ext(
    sprite_index,
    image_index,
    x,
    y,
    current_scale,
    current_scale,
    current_angle,
    image_blend,
    1
);


// =====================================================
// 3. TEXTO
// =====================================================

draw_set_font(fnt_balatro_16bit);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_black);


// =====================================================
// ÁREA SEGURA DA CARTA
// =====================================================

// Deixe uma margem de segurança
var _max_width = 60;
var _line_sep = 20;

// Escala da fonte
var _text_scale = 0.55;


// =====================================================
// TEXTO
// =====================================================

draw_text_ext_transformed(
    x,
    y,
    option_text,
    _line_sep,
    _max_width,
    _text_scale,
    _text_scale,
    current_angle
);