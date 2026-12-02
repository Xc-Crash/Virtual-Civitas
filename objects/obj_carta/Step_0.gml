// =====================================================
// 1. BALANÇO E FLUTUAÇÃO
// =====================================================

wobble_timer += wobble_speed;

var _floating_y = sin(wobble_timer * 0.8) * 4;


// =====================================================
// 2. VERIFICA SE O MOUSE ESTÁ SOBRE A CARTA
// =====================================================

var _mouse_hover = position_meeting(mouse_x, mouse_y, id);

hovered = _mouse_hover;


// =====================================================
// 3. CARTA COM HOVER
// =====================================================

if (hovered)
{
    target_scale = 1.2;

    shadow_offset = 18;

    hover_lift = 40;

    // Coloca a carta acima das outras
    depth = -100;


    // =================================================
    // ROTAÇÃO BASEADA NA POSIÇÃO DO MOUSE
    // =================================================

    var _dist_x = (mouse_x - x) / (card_width * 0.5);

    _dist_x = clamp(_dist_x, -1, 1);

    var _auto_wobble =
        sin(wobble_timer * 1.5)
        * (wobble_intensity * 1.8);

    target_angle =
        (_dist_x * -10)
        + _auto_wobble;


    // =================================================
    // FUMAÇA
    // =================================================

    if (variable_global_exists("part_system")
    && variable_global_exists("part_smoke"))
    {
        part_particles_create(
            global.part_system,
            x + random_range(-card_width * 0.35, card_width * 0.35),
            y + random_range(-card_height * 0.35, card_height * 0.35),
            global.part_smoke,
            1
        );
    }


    // =================================================
    // FUMAÇA COM MOVIMENTO DO MOUSE
    // =================================================

    if (!variable_instance_exists(id, "mouse_x_prev"))
    {
        mouse_x_prev = mouse_x;
        mouse_y_prev = mouse_y;
    }

    var _mouse_dist = point_distance(
        mouse_x,
        mouse_y,
        mouse_x_prev,
        mouse_y_prev
    );

    if (_mouse_dist > 6)
    {
        var _extra_smoke = irandom_range(1, 3);

        if (variable_global_exists("part_system")
        && variable_global_exists("part_smoke"))
        {
            part_particles_create(
                global.part_system,
                mouse_x,
                mouse_y,
                global.part_smoke,
                _extra_smoke
            );
        }
    }

    mouse_x_prev = mouse_x;
    mouse_y_prev = mouse_y;
}


// =====================================================
// 4. CARTA SEM HOVER
// =====================================================

else
{
    target_scale = 1.0;

    shadow_offset = 6;

    hover_lift = 0;

    depth = -target_x;

    target_angle =
        sin(wobble_timer)
        * wobble_intensity;
}


// =====================================================
// 5. MOVIMENTO SUAVE
// =====================================================

x = lerp(
    x,
    target_x,
    0.15
);

y = lerp(
    y,
    (target_y - hover_lift) + _floating_y,
    0.15
);


// =====================================================
// 6. ESCALA SUAVE
// =====================================================

current_scale = lerp(
    current_scale,
    target_scale,
    0.2
);


// =====================================================
// 7. ROTAÇÃO SUAVE
// =====================================================

current_angle = lerp(
    current_angle,
    target_angle,
    0.15
);


// =====================================================
// 8. SOMBRA SUAVE
// =====================================================

current_shadow_offset = lerp(
    current_shadow_offset,
    shadow_offset,
    0.2
);