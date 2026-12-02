function QuizQuestion(_question_text, _alt_A, _alt_B, _alt_C, _correct_answer, _explanation) constructor {
    
    text = _question_text;
    
    // Cria as opções
    options = [
        _alt_A,
        _alt_B,
        _alt_C
    ];
    
    // Guarda o TEXTO da resposta correta antes de embaralhar
    var _correct_text = options[_correct_answer];
    
    // Embaralha as respostas
    options = array_shuffle(options);
    
    // Descobre em qual posição a resposta correta ficou
    correct_answer = -1;
    
    for (var i = 0; i < array_length(options); i++) {
        
        if (options[i] == _correct_text) {
            correct_answer = i;
            break;
        }
    }
    
    // Explicação
    explanation = _explanation;
}