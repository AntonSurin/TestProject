create sequence organization.title_id_seq;

alter sequence organization.title_id_seq owner to postgres;

alter sequence organization.title_id_seq owned by organization.title.id;

