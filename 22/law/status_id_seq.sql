create sequence law.status_id_seq;

alter sequence law.status_id_seq owner to postgres;

alter sequence law.status_id_seq owned by law.status.id;

