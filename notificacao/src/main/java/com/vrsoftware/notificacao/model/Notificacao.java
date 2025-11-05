package com.vrsoftware.notificacao.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Notificacao {
    private String mensagemId;
    private String conteudoMensagem;
    private String status;
}
