create sequence "group".parametr_id_seq;

alter sequence "group".parametr_id_seq owner to postgres;

alter sequence "group".parametr_id_seq owned by "group".parametr.id;

