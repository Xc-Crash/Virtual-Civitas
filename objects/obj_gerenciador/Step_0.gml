// ============================================================
// 0. CONTROLE DO INPUT (PC E MOBILE)
// ============================================================
var _input_pressed = false;
var _input_down = false;
var _mx = mouse_x;
var _my = mouse_y;

if (MOBILE) {
    _input_pressed = device_mouse_check_button_pressed(0, mb_left);
    _input_down    = device_mouse_check_button(0, mb_left);
    _mx            = device_mouse_x(0);
    _my            = device_mouse_y(0);
} else {
    _input_pressed = mouse_check_button_pressed(mb_left);
    _input_down    = mouse_check_button(mb_left);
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
        
        var _screen_center = room_width / 2;
        var _card_spacing = 260;
        
        for (var i = 0; i < 3; i++) {
            var _spawn_x = _screen_center + ((i - 1) * _card_spacing);
            var _spawn_y = room_height - 180;
            
            var _card = instance_create_layer(_spawn_x, _spawn_y, "Instances", obj_carta);
            _card.target_x = _spawn_x;
            _card.target_y = _spawn_y;
            _card.option_index = i;
            _card.option_text = current_question.options[i];
        }
        
        game_state = "waiting_answer";
    } else {
        game_state = "game_over";
        feedback_text = "FIM DE JOGO!";
        feedback_color = c_red;
    }
}

// ============================================================
// 3. AGUARDA O JOGADOR CLICAR/TOCAR EM "CONTINUAR"
// ============================================================
if (game_state == "showing_result") {
    var _button_w = 320;
    var _button_h = 68;
    var _button_x = (room_width - _button_w) / 2;
    var _button_y = 535;
    
    var _inside_button = (
        _mx >= _button_x && _mx <= _button_x + _button_w &&
        _my >= _button_y && _my <= _button_y + _button_h
    );
    
    if (_input_pressed && !mobile_touch_lock && _inside_button) {
        mobile_touch_lock = true;
        
        if (pontos_totais >= meta_pontos) {
            game_state = "victory";
            feedback_text = "Parabéns! Você atingiu a meta!";
            feedback_color = c_gold;
        } else if (array_length(deck) == 0) {
            game_state = "game_over";
            feedback_text = "SEM MAIS CARTAS!";
            feedback_color = c_red;
        } else {
            game_state = "draw_cards";
        }
    }
}

// ============================================================
// 4. REINICIAR NA VITÓRIA OU NO GAME OVER (PC E MOBILE)
// ============================================================
if (game_state == "victory" || game_state == "game_over") {
    var _restart_w = 380;
    var _restart_h = 70;
    var _restart_x = (room_width - _restart_w) / 2;
    var _restart_y = 480;
    
    var _clicou_reiniciar = (
        _input_pressed && !mobile_touch_lock &&
        _mx >= _restart_x && _mx <= _restart_x + _restart_w &&
        _my >= _restart_y && _my <= _restart_y + _restart_h
    );
    
    if (_clicou_reiniciar || (!MOBILE && keyboard_check_pressed(ord("R")))) {
        mobile_touch_lock = true;
        game_restart();
    }
}