tempo++;

// Efeito elástico: cresce rápido e estabiliza usando uma onda seno
if (escala < 1.4) {
    escala += 0.15;
}

// Conforme o tempo passa, a gravidade para e o texto começa a sumir
if (tempo > 20) {
    gravity = 0;
    vspeed = -1; // Sobe bem devagarzinho
    alfa -= 0.03; // Começa o fade out
}

// Reduz o tremor gradativamente
if (tremor > 0) {
    tremor -= 0.2;
}

// Destrói ao sumir completamente
if (alfa <= 0) {
    instance_destroy();
}
