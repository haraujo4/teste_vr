package com.vrsoftware.notificacao.controller;

import com.vrsoftware.notificacao.dto.NotificacaoRequestDTO;
import com.vrsoftware.notificacao.model.Notificacao;
import com.vrsoftware.notificacao.service.NotificacaoService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/notificacao")
@RequiredArgsConstructor
@CrossOrigin
public class NotificacaoController {

    private final NotificacaoService service;

    @PostMapping("/enviar")
    public ResponseEntity<?> enviar(@RequestBody NotificacaoRequestDTO dto) {
        service.publicarNotificacao(dto);
        return ResponseEntity.accepted().body("Mensagem recebida. ID: " + dto.getMensagemId());
    }

    @GetMapping("/status/{id}")
    public ResponseEntity<?> status(@PathVariable("id") String id) {
        Notificacao notificacao = service.obterStatus(id);
        return ResponseEntity.ok(notificacao);
    }
}
