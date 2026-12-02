if (
    hovered
    && obj_gerenciador.game_state == "waiting_answer"
    && !obj_gerenciador.mobile_touch_lock
) {
    
    // Bloqueia imediatamente novos cliques
    obj_gerenciador.mobile_touch_lock = true;
    
    
    // Verifica se a resposta está correta
    var _correct =
        (option_index == obj_gerenciador.current_question.correct_answer);
    
    
    with (obj_gerenciador) {
        
        if (_correct) {
            
            // Calcula os pontos
            var _pts = fichas_base * combo_mult;
            
            pontos_totais += _pts;
            
            // Aumenta o combo até 5x
            combo_mult = min(combo_mult + 1, 5);
            
            feedback_text =
                "ACERTOU! +" + string(_pts) + " PTS";
            
            feedback_color = c_lime;
            
        } else {
            
            // Errou: reinicia o combo
            combo_mult = 1;
            
            feedback_text = "ERROU!";
            feedback_color = c_red;
        }
        
        // Guarda a explicação
        feedback_explanation = current_question.explanation;
        
        // Entra na tela de resultado
        game_state = "showing_result";
    }
    
    
    // =====================================================
    // EXPLOSÃO DE FUMAÇA
    // =====================================================
    
    with (obj_carta) {
        
        if (variable_global_exists("part_system")
        && variable_global_exists("part_smoke")) {
            
            part_particles_create(
                global.part_system,
                x,
                y,
                global.part_smoke,
                8
            );
        }
        
        instance_destroy();
    }
}