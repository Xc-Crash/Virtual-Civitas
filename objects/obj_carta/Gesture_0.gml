var _input = false;

if (MOBILE) {
    
    _input = device_mouse_check_button_pressed(
        0,
        mb_left
    );
    
} else {
    
    _input = mouse_check_button_pressed(mb_left);
}


if (
    hovered
    && obj_gerenciador.game_state == "waiting_answer"
    && !obj_gerenciador.mobile_touch_lock
    && _input
) {
    
    obj_gerenciador.mobile_touch_lock = true;
    
    var _correct =
        (option_index == obj_gerenciador.current_question.correct_answer);
    
    
    with (obj_gerenciador) {
        
        if (_correct) {
            
            var _pts = fichas_base * combo_mult;
            
            pontos_totais += _pts;
            
            combo_mult = min(combo_mult + 1, 5);
            
            feedback_text =
                "ACERTOU! +" + string(_pts) + " PTS";
            
            feedback_color = c_lime;
            
        } else {
            
            combo_mult = 1;
            
            feedback_text = "ERROU!";
            feedback_color = c_red;
        }
        
        feedback_explanation = current_question.explanation;
        
        game_state = "showing_result";
    }
    
    
    // Explosão de fumaça
    with (obj_carta) {
        
        part_particles_create(
            global.part_system,
            x,
            y,
            global.part_smoke,
            8
        );
        
        instance_destroy();
    }
}