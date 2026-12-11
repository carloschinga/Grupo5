package com.citasmedicas.sistema_citas_medicas.service;

import com.citasmedicas.sistema_citas_medicas.websocket.RealtimeWebSocketHandler;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.amqp.AmqpException;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.stereotype.Service;

@Service
public class RealtimeService {

    private static final Logger log =
            LoggerFactory.getLogger(RealtimeService.class);

    private final RealtimeWebSocketHandler handler;
    private final ObjectProvider<RabbitRealtime> rabbitRealtime;

    public RealtimeService(
            RealtimeWebSocketHandler handler,
            ObjectProvider<RabbitRealtime> rabbitRealtime) {
        this.handler = handler;
        this.rabbitRealtime = rabbitRealtime;
    }

    public void notificar(String tipo, String accion, Object id) {
        String mensaje = limpiar(tipo)
                + "|" + limpiar(accion)
                + "|" + (id == null ? "" : limpiar(String.valueOf(id)));

        RabbitRealtime broker = rabbitRealtime.getIfAvailable();

        if (broker != null) {
            try {
                broker.publicar(mensaje);
                return;
            } catch (AmqpException e) {
                log.warn("No se pudo publicar el aviso en RabbitMQ", e);
            }
        }

        handler.enviarATodos(mensaje);
    }

    private String limpiar(String valor) {
        if (valor == null) {
            return "";
        }

        return valor
                .replace("|", "_")
                .replace("\n", " ")
                .replace("\r", " ");
    }
}