package com.citasmedicas.sistema_citas_medicas.service;

import com.citasmedicas.sistema_citas_medicas.websocket.RealtimeWebSocketHandler;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.context.annotation.Profile;
import org.springframework.stereotype.Component;

@Component
@Profile("rabbitmq")
public class RabbitRealtime {

    private final RabbitTemplate rabbitTemplate;
    private final RealtimeWebSocketHandler handler;

    public RabbitRealtime(
            RabbitTemplate rabbitTemplate,
            RealtimeWebSocketHandler handler) {
        this.rabbitTemplate = rabbitTemplate;
        this.handler = handler;
    }

    public void publicar(String mensaje) {
        rabbitTemplate.convertAndSend(RabbitRealtimeConfig.EXCHANGE, "", mensaje);
    }

    @RabbitListener(queues = "#{@realtimeQueue.name}")
    public void recibir(String mensaje) {
        handler.enviarATodos(mensaje);
    }
}