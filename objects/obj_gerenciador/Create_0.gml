
deck = [];

// Pergunta 1
array_push(deck, new QuizQuestion(
    "Por que o cooperativismo é importante para o desenvolvimento comunitário?",
    "Fortalece a colaboração e a divisão de responsabilidades",
    "Estimula a competição individual entre os moradores",
    "Concentra as decisões nas mãos de poucas pessoas",
    0,
    "O cooperativismo incentiva a participação coletiva, permitindo que as pessoas compartilhem responsabilidades, recursos e conhecimentos para alcançar objetivos comuns."
));

// Pergunta 2
array_push(deck, new QuizQuestion(
    "Qual característica diferencia o empreendedorismo social do tradicional?",
    "Prioriza a solução de problemas sociais, além da sustentabilidade financeira",
    "Busca exclusivamente o aumento do lucro dos investidores",
    "Evita parcerias com organizações da comunidade",
    0,
    "O empreendedorismo social utiliza estratégias empreendedoras para enfrentar problemas sociais. Embora possa gerar receita, seu principal propósito é produzir impacto positivo na sociedade."
));

// Pergunta 3
array_push(deck, new QuizQuestion(
    "Como uma escola de gastronomia social pode contribuir para a comunidade?",
    "Oferecendo capacitação profissional e oportunidades de geração de renda",
    "Substituindo todas as políticas públicas de alimentação",
    "Limitando o conhecimento culinário aos profissionais já empregados",
    0,
    "A capacitação em gastronomia pode desenvolver habilidades profissionais, ampliar oportunidades de trabalho e contribuir para a autonomia financeira dos participantes."
));

// Pergunta 4
array_push(deck, new QuizQuestion(
    "Qual é o principal benefício de uma horta comunitária sustentável?",
    "Integrar produção de alimentos, educação ambiental e participação coletiva",
    "Eliminar a necessidade de planejamento agrícola",
    "Garantir que todos os alimentos produzidos sejam vendidos",
    0,
    "Uma horta comunitária pode fortalecer a segurança alimentar, promover práticas sustentáveis e estimular a colaboração entre os moradores."
));

// Pergunta 5
array_push(deck, new QuizQuestion(
    "Por que projetos de geração de renda devem considerar a realidade local?",
    "Para utilizar recursos e habilidades da comunidade de forma adequada",
    "Para impedir que os moradores desenvolvam novas habilidades",
    "Para depender exclusivamente de investimentos externos",
    0,
    "Considerar as necessidades, os recursos e as habilidades locais aumenta as chances de continuidade do projeto e fortalece a autonomia econômica da comunidade."
));

// Pergunta 6
array_push(deck, new QuizQuestion(
    "Qual estratégia contribui para combater a fome de maneira sustentável?",
    "Combinar assistência imediata com ações de inclusão produtiva",
    "Distribuir alimentos apenas durante períodos de emergência",
    "Concentrar recursos somente em campanhas publicitárias",
    0,
    "A assistência alimentar é essencial em situações de necessidade, mas ações de capacitação, geração de renda e fortalecimento de políticas públicas também ajudam a enfrentar as causas da fome."
));

// Pergunta 7
array_push(deck, new QuizQuestion(
    "Qual prática torna um comitê comunitário mais eficiente?",
    "Planejar ações com participação dos moradores e avaliação dos resultados",
    "Tomar decisões sem consultar as pessoas beneficiadas",
    "Executar projetos sem estabelecer objetivos definidos",
    0,
    "A participação comunitária permite identificar necessidades reais. O planejamento e a avaliação ajudam a organizar recursos e verificar se as ações estão produzindo resultados."
));

// Pergunta 8
array_push(deck, new QuizQuestion(
    "O que caracteriza a atuação de um empreendedor cidadão?",
    "Identificar problemas coletivos e mobilizar recursos para transformá-los",
    "Esperar que todas as mudanças sejam realizadas por outras pessoas",
    "Desenvolver iniciativas sem considerar seus impactos sociais",
    0,
    "O empreendedor cidadão reconhece desafios de sua realidade e busca soluções por meio da iniciativa, da responsabilidade social e da colaboração com outras pessoas."
));


// Inverte o deck para que a Pergunta 1 saia primeiro no array_pop
array_reverse_ext(deck);


// Pergunta atual
current_question = noone;


// Estado inicial
game_state = "draw_cards";


// Meta e Pontuação
meta_pontos = 250;
pontos_totais = 0;
fichas_base = 10;
combo_mult = 1;


// Feedback
feedback_text = "";
feedback_explanation = "";
feedback_color = c_white;

c_gold = make_color_rgb(255, 215, 0);


// Sistema de Partículas de Fumaça
global.part_system = part_system_create();
part_system_depth(global.part_system, depth + 1);

global.part_smoke = part_type_create();

part_type_shape(
    global.part_smoke,
    pt_shape_smoke
);

part_type_size(
    global.part_smoke,
    0.2,
    0.4,
    0.01,
    0
);

part_type_color3(
    global.part_smoke,
    c_white,
    c_gray,
    c_dkgray
);

part_type_alpha3(
    global.part_smoke,
    0.6,
    0.3,
    0
);

part_type_life(
    global.part_smoke,
    20,
    40
);

part_type_speed(
    global.part_smoke,
    0.5,
    1.5,
    -0.02,
    0
);

part_type_direction(
    global.part_smoke,
    80,
    100,
    0,
    2
);

mobile_touch_lock = false;

audio_stop_sound(Sd_Prefeitura);
audio_play_sound(Sd_Cartas, 0, true);