create sequence counter.verification_history_id_seq;

alter sequence counter.verification_history_id_seq owner to postgres;

alter sequence counter.verification_history_id_seq owned by counter.verification_history.id;

