package com.vrsoftware.notificacao.service;

import com.vrsoftware.notificacao.dto.NotificacaoRequestDTO;
import com.vrsoftware.notificacao.model.Notificacao;
import com.vrsoftware.notificacao.repository.NotificacaoRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class NotificacaoService {

    private final NotificacaoRepository repository;

    public void publicarNotificacao(NotificacaoRequestDTO dto) {
        if (dto.getMensagemId() == null || dto.getConteudoMensagem() == null) {
            throw new IllegalArgumentException("mensagemId e conteudoMensagem são obrigatórios");
        }
        Notificacao notificacao = new Notificacao(
                dto.getMensagemId(),
                dto.getConteudoMensagem(),
                "ENVIADO"
        );
        repository.enviarParaFila(notificacao);
    }

    public Notificacao obterStatus(String id) {
        return repository.obterStatusDaFila(id);
    }
}
