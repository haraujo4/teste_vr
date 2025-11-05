package com.vrsoftware.notificacao.config;

import org.springframework.amqp.core.Queue;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class RabbitMQConfig {

    public static final String FILA_ENTRADA = "fila.notificacao.entrada.helisson";
    public static final String FILA_STATUS = "fila.notificacao.status.helisson";

    @Bean
    public Queue filaEntrada() {
        return new Queue(FILA_ENTRADA, false);
    }

    @Bean
    public Queue filaStatus() {
        return new Queue(FILA_STATUS, false);
    }
}
