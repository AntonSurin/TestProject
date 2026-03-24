create sequence organization.list_id_seq;

alter sequence organization.list_id_seq owner to postgres;

alter sequence organization.list_id_seq owned by organization.list.id;

