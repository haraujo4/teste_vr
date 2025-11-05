package com.vrsoftware.notificacao.consumer;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.vrsoftware.notificacao.config.RabbitMQConfig;
import com.vrsoftware.notificacao.model.Notificacao;
import lombok.RequiredArgsConstructor;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class NotificacaoConsumer {

    private final RabbitTemplate rabbitTemplate;
    private final ObjectMapper mapper = new ObjectMapper();

    @RabbitListener(queues = RabbitMQConfig.FILA_ENTRADA)
    public void consumirEntrada(String mensagemJson) {
        try {
            Notificacao notificacao = mapper.readValue(mensagemJson, Notificacao.class);
            System.out.println("📥 Recebida mensagem: " + notificacao);

            Thread.sleep(2000);

            notificacao.setStatus("PROCESSADO_SUCESSO");
            String jsonStatus = mapper.writeValueAsString(notificacao);

            rabbitTemplate.convertAndSend(RabbitMQConfig.FILA_STATUS, jsonStatus);
            System.out.println("✅ Enviada para fila de status: " + jsonStatus);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
