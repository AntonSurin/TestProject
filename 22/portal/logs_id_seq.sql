create sequence portal.logs_id_seq;

alter sequence portal.logs_id_seq owner to postgres;

alter sequence portal.logs_id_seq owned by portal.logs.id;

