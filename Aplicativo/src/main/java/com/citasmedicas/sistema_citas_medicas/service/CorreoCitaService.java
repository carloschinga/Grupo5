package com.citasmedicas.sistema_citas_medicas.service;

import com.citasmedicas.sistema_citas_medicas.entity.Cita;
import com.citasmedicas.sistema_citas_medicas.repository.CitaRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.amqp.AmqpException;
import org.springframework.amqp.AmqpRejectAndDontRequeueException;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Profile;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;
import org.springframework.transaction.event.TransactionPhase;
import org.springframework.transaction.event.TransactionalEventListener;

import java.time.format.DateTimeFormatter;

@Service
@Profile("rabbitmq & correo")
public class CorreoCitaService {

    public record CitaConfirmada(Long idCita) {}

    private static final Logger log =
            LoggerFactory.getLogger(CorreoCitaService.class);

    private static final DateTimeFormatter FECHA =
            DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter HORA =
            DateTimeFormatter.ofPattern("HH:mm");

    private final RabbitTemplate rabbitTemplate;
    private final JavaMailSender mailSender;
    private final CitaRepository citaRepository;
    private final String remitente;

    public CorreoCitaService(
            RabbitTemplate rabbitTemplate,
            JavaMailSender mailSender,
            CitaRepository citaRepository,
            @Value("${citas.mail.from:citas@example.test}") String remitente) {
        this.rabbitTemplate = rabbitTemplate;
        this.mailSender = mailSender;
        this.citaRepository = citaRepository;
        this.remitente = remitente;
    }

    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    public void encolarConfirmacion(CitaConfirmada evento) {
        try {
            rabbitTemplate.convertAndSend(
                    "",
                    RabbitRealtimeConfig.COLA_CORREO,
                    evento.idCita().toString());
        } catch (AmqpException e) {
            log.error("No se pudo encolar el correo de la cita {}",
                    evento.idCita(), e);
        }
    }

    @RabbitListener(
            queues = RabbitRealtimeConfig.COLA_CORREO,
            autoStartup = "${citas.correo.consumidor.activo:true}")
    public void enviarConfirmacion(String idCita) {
        try {
            Cita cita = citaRepository.findById(Long.valueOf(idCita))
                    .orElseThrow();

            if (!"CONFIRMADA".equalsIgnoreCase(cita.getEstado())) {
                return;
            }

            String destinatario = cita.getPaciente().getCorreo();
            if (destinatario == null || destinatario.isBlank()) {
                throw new IllegalStateException("El paciente no tiene correo");
            }

            SimpleMailMessage correo = new SimpleMailMessage();
            correo.setFrom(remitente);
            correo.setTo(destinatario);
            correo.setSubject("Confirmación de cita #" + idCita);
            correo.setText("""
                    Tu cita ha sido confirmada.

                    Fecha: %s
                    Hora: %s

                    Sistema de Citas Médicas
                    """.formatted(
                    cita.getHorario().getFecha().format(FECHA),
                    cita.getHorario().getHora().format(HORA)));

            mailSender.send(correo);
        } catch (RuntimeException e) {
            throw new AmqpRejectAndDontRequeueException(
                    "No se pudo enviar el correo de la cita " + idCita, e);
        }
    }
}