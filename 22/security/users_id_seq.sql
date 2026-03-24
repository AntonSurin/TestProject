create sequence security.users_id_seq;

alter sequence security.users_id_seq owner to postgres;

alter sequence security.users_id_seq owned by security.users.id;

