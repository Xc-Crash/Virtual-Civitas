// ============================================================
// OBJ_GERENCIADOR - STEP EVENT
// ============================================================


// ============================================================
// 0. CONTROLE DO INPUT
// ============================================================

var _input_pressed = false;
var _input_down = false;

if (MOBILE) {
    
    _input_pressed = device_mouse_check_button_pressed(0, mb_left);
    _input_down = device_mouse_check_button(0, mb_left);
    
} else {
    
    _input_pressed = mouse_check_button_pressed(mb_left);
    _input_down = mouse_check_button(mb_left);
}


// ============================================================
// 1. LIBERA O BLOQUEIO SOMENTE QUANDO O INPUT FOR SOLTO
// ============================================================

if (!_input_down) {
    mobile_touch_lock = false;
}


// ============================================================
// 2. PUXA AS CARTAS PARA A RODADA
// ============================================================

if (game_state == "draw_cards") {
    
    feedback_text = "";
    feedback_explanation = "";
    feedback_color = c_white;
    
    
    if (array_length(deck) > 0) {
        
        current_question = array_pop(deck);
        
        
        // ====================================================
        // CONFIGURAÇÃO DAS CARTAS
        // ====================================================
        
        var _screen_center = room_width / 2;
        var _card_spacing = 260;
        
        
        for (var i = 0; i < 3; i++) {
            
            var _spawn_x =
                _screen_center + ((i - 1) * _card_spacing);
            
            var _spawn_y =
                room_height - 180;
            
            
            var _card = instance_create_layer(
                _spawn_x,
                _spawn_y,
                "Instances",
                obj_carta
            );
            
            
            _card.target_x = _spawn_x;
            _card.target_y = _spawn_y;
            
            _card.option_index = i;
            _card.option_text =
                current_question.options[i];
        }
        
        
        game_state = "waiting_answer";
    }
    
    else {
        
        game_state = "game_over";
        
        feedback_text = "FIM DE JOGO!";
        feedback_color = c_red;
    }
}


// ============================================================
// 3. AGUARDA O JOGADOR CLICAR EM "CONTINUAR"
// ============================================================

if (game_state == "showing_result") {
    
    var _button_w = 300;
    var _button_h = 60;
    
    var _button_x =
        (room_width - _button_w) / 2;
    
    var _button_y = 540;
    
    
    var _inside_button =
        mouse_x >= _button_x
        &&
        mouse_x <= _button_x + _button_w
        &&
        mouse_y >= _button_y
        &&
        mouse_y <= _button_y + _button_h;
    
    
    if (
        _input_pressed
        &&
        !mobile_touch_lock
        &&
        _inside_button
    ) {
        
        mobile_touch_lock = true;
        
        
        // ====================================================
        // VITÓRIA
        // ====================================================
        
        if (pontos_totais >= meta_pontos) {
            
            game_state = "victory";
            
            feedback_text =
                "Parabéns! Você acertou todas as respostas!";
            
            feedback_color = c_gold;
        }
        
        
        // ====================================================
        // FIM DAS PERGUNTAS SEM VITÓRIA
        // ====================================================
        
        else if (array_length(deck) == 0) {
            
            game_state = "game_over";
            
            feedback_text = "SEM MAIS CARTAS!";
            feedback_color = c_red;
        }
        
        
        // ====================================================
        // PRÓXIMA PERGUNTA
        // ====================================================
        
        else {
            
            game_state = "draw_cards";
        }
    }
}


// ============================================================
// 4. REINICIAR SOMENTE QUANDO HOUVER VITÓRIA
// ============================================================

if (game_state == "victory") {
    
    
    // ========================================================
    // PC
    // ========================================================
    
    if (!MOBILE) {
        
        if (keyboard_check_pressed(ord("R"))) {
            
            // Reinicia o jogo INTEIRO
            game_restart();
        }
    }
    
    
    // ========================================================
    // MOBILE
    // ========================================================
    
    if (MOBILE) {
        
        if (
            _input_pressed
            &&
            !mobile_touch_lock
        ) {
            
            mobile_touch_lock = true;
            
            // Reinicia o jogo INTEIRO
            game_restart();
        }
    }
}