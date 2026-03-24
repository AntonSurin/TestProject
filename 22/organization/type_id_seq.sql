create sequence organization.type_id_seq;

alter sequence organization.type_id_seq owner to postgres;

alter sequence organization.type_id_seq owned by organization.type.id;

