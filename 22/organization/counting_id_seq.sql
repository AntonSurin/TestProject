create sequence organization.counting_id_seq;

alter sequence organization.counting_id_seq owner to postgres;

alter sequence organization.counting_id_seq owned by organization.counting.id;

