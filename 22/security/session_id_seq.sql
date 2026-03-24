create sequence security.session_id_seq;

alter sequence security.session_id_seq owner to postgres;

alter sequence security.session_id_seq owned by security.session.id;

