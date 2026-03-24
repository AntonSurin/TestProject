create sequence service.outbox_id_seq;

alter sequence service.outbox_id_seq owner to postgres;

alter sequence service.outbox_id_seq owned by service.outbox.id;

