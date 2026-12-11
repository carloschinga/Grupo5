package com.citasmedicas.sistema_citas_medicas.service;

import org.springframework.amqp.core.AnonymousQueue;
import org.springframework.amqp.core.Binding;
import org.springframework.amqp.core.BindingBuilder;
import org.springframework.amqp.core.FanoutExchange;
import org.springframework.amqp.core.Queue;
import org.springframework.amqp.core.QueueBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

@Configuration(proxyBeanMethods = false)
@Profile("rabbitmq")
public class RabbitRealtimeConfig {

    static final String EXCHANGE = "citas.realtime";
    static final String COLA_CORREO = "citas.correo.confirmacion";
    static final String COLA_ERRORES_CORREO = "citas.correo.errores";

    @Bean
    public FanoutExchange realtimeExchange() {
        return new FanoutExchange(EXCHANGE);
    }

    @Bean
    public AnonymousQueue realtimeQueue() {
        return new AnonymousQueue();
    }

    @Bean
    public Binding realtimeBinding(
            AnonymousQueue realtimeQueue,
            FanoutExchange realtimeExchange) {
        return BindingBuilder.bind(realtimeQueue).to(realtimeExchange);
    }

    @Bean
    public Queue colaConfirmacionCorreo() {
        return QueueBuilder.durable(COLA_CORREO)
                .deadLetterExchange("")
                .deadLetterRoutingKey(COLA_ERRORES_CORREO)
                .build();
    }

    @Bean
    public Queue colaErroresCorreo() {
        return QueueBuilder.durable(COLA_ERRORES_CORREO).build();
    }
}