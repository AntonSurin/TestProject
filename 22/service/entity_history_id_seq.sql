create sequence service.entity_history_id_seq;

alter sequence service.entity_history_id_seq owner to postgres;

alter sequence service.entity_history_id_seq owned by service.entity_history.id;

