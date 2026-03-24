create sequence counter.authorization_id_seq;

alter sequence counter.authorization_id_seq owner to postgres;

alter sequence counter.authorization_id_seq owned by counter."authorization".id;

