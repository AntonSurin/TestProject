create sequence fine.history_id_seq;

alter sequence fine.history_id_seq owner to postgres;

alter sequence fine.history_id_seq owned by fine.history.id;

