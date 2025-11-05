package com.vrsoftware.notificacao.repository;

import com.vrsoftware.notificacao.model.Notificacao;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;
import org.springframework.amqp.rabbit.core.RabbitTemplate;

import static org.junit.jupiter.api.Assertions.*;

class NotificacaoRepositoryTest {

    private RabbitTemplate rabbitTemplate;
    private NotificacaoRepository repository;

    @BeforeEach
    void setup() {
        rabbitTemplate = Mockito.mock(RabbitTemplate.class);
        repository = new NotificacaoRepository(rabbitTemplate);
    }

    @Test
    void deveSalvarENotificarFilaComSucesso() {
        Notificacao notificacao = new Notificacao("1", "Conteúdo", "ENVIADO");

        assertDoesNotThrow(() -> repository.enviarParaFila(notificacao));
    }

    @Test
    void deveRetornarStatusPendenteQuandoNaoHouverMensagem() {
        Notificacao notificacao = repository.obterStatusDaFila("123");
        assertEquals("PENDENTE_PROCESSAMENTO", notificacao.getStatus());
    }
}
