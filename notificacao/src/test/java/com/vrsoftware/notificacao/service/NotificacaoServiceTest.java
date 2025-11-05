package com.vrsoftware.notificacao.service;

import com.vrsoftware.notificacao.dto.NotificacaoRequestDTO;
import com.vrsoftware.notificacao.model.Notificacao;
import com.vrsoftware.notificacao.repository.NotificacaoRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

class NotificacaoServiceTest {

    private NotificacaoRepository repository;
    private NotificacaoService service;

    @BeforeEach
    void setup() {
        repository = Mockito.mock(NotificacaoRepository.class);
        service = new NotificacaoService(repository);
    }

    @Test
    void devePublicarNotificacaoComSucesso() {
        NotificacaoRequestDTO dto = new NotificacaoRequestDTO();
        dto.setMensagemId("1");
        dto.setConteudoMensagem("Teste de mensagem");

        service.publicarNotificacao(dto);

        verify(repository, times(1)).enviarParaFila(any(Notificacao.class));
    }

    @Test
    void deveLancarExcecaoQuandoMensagemIdForNulo() {
        NotificacaoRequestDTO dto = new NotificacaoRequestDTO();
        dto.setConteudoMensagem("Mensagem sem ID");

        org.junit.jupiter.api.Assertions.assertThrows(
                IllegalArgumentException.class,
                () -> service.publicarNotificacao(dto)
        );
    }
}
