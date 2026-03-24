create sequence fine.history_full_id_seq;

alter sequence fine.history_full_id_seq owner to postgres;

alter sequence fine.history_full_id_seq owned by fine.history_full.id;

