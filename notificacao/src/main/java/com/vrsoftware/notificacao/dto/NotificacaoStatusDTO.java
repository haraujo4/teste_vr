package com.vrsoftware.notificacao.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class NotificacaoStatusDTO {
    private String mensagemId;
    private String status;
}
