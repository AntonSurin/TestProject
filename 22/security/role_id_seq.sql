create sequence security.role_id_seq;

alter sequence security.role_id_seq owner to postgres;

alter sequence security.role_id_seq owned by security.role.id;

