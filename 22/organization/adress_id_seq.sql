create sequence organization.adress_id_seq;

alter sequence organization.adress_id_seq owner to postgres;

alter sequence organization.adress_id_seq owned by organization.adress.id;

