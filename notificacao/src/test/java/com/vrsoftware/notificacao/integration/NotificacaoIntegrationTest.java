package com.vrsoftware.notificacao.integration;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.vrsoftware.notificacao.dto.NotificacaoRequestDTO;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@AutoConfigureMockMvc
class NotificacaoIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper mapper;

    @Test
    void deveEnviarNotificacaoComSucesso() throws Exception {
        NotificacaoRequestDTO dto = new NotificacaoRequestDTO();
        dto.setMensagemId("abc123");
        dto.setConteudoMensagem("Mensagem de integração");

        mockMvc.perform(post("/api/notificacao/enviar")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(mapper.writeValueAsString(dto)))
                .andExpect(status().isAccepted());
    }

    @Test
    void deveRetornarStatusComSucesso() throws Exception {
        mockMvc.perform(get("/api/notificacao/status/abc123"))
                .andExpect(status().isOk());
    }
}
