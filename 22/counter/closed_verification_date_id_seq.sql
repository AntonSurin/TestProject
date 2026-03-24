create sequence counter.closed_verification_date_id_seq;

alter sequence counter.closed_verification_date_id_seq owner to postgres;

alter sequence counter.closed_verification_date_id_seq owned by counter.closed_verification_date.id;

