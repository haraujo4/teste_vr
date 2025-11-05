package com.vrsoftware.notificacao.repository;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.vrsoftware.notificacao.config.RabbitMQConfig;
import com.vrsoftware.notificacao.model.Notificacao;
import lombok.RequiredArgsConstructor;
import org.springframework.amqp.core.Message;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.stereotype.Repository;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Repository
@RequiredArgsConstructor
public class NotificacaoRepository {

    private final RabbitTemplate rabbitTemplate;
    private final ObjectMapper mapper = new ObjectMapper();
    private final Map<String, Notificacao> cache = new ConcurrentHashMap<>();

    public void enviarParaFila(Notificacao notificacao) {
        try {
            String json = mapper.writeValueAsString(notificacao);
            rabbitTemplate.convertAndSend(RabbitMQConfig.FILA_ENTRADA, json);
            cache.put(notificacao.getMensagemId(), notificacao);
            System.out.println("🚀 Publicada na fila de entrada: " + json);
        } catch (Exception e) {
            throw new RuntimeException("Erro ao publicar na fila: " + e.getMessage(), e);
        }
    }

    public Notificacao obterStatusDaFila(String mensagemId) {
        try {
            Message message = rabbitTemplate.receive(RabbitMQConfig.FILA_STATUS, 2000);
            if (message == null) {
                System.out.println("Nenhuma mensagem de status disponível no momento.");
                Notificacao cacheada = cache.get(mensagemId);
                if (cacheada != null) {
                    cacheada.setStatus("PENDENTE_PROCESSAMENTO");
                    return cacheada;
                }
                return new Notificacao(mensagemId, null, "PENDENTE_PROCESSAMENTO");
            }

            String body = new String(message.getBody());
            Notificacao notificacao = mapper.readValue(body, Notificacao.class);

            if (notificacao.getMensagemId().equals(mensagemId)) {
                cache.put(mensagemId, notificacao);
                return notificacao;
            }

            return new Notificacao(mensagemId, null, "STATUS_DESCONHECIDO");

        } catch (Exception e) {
            e.printStackTrace();
            return new Notificacao(mensagemId, null, "ERRO_AO_CONSULTAR");
        }
    }
}
