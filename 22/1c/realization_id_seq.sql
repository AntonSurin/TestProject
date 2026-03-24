create sequence "1c".realization_id_seq;

alter sequence "1c".realization_id_seq owner to postgres;

alter sequence "1c".realization_id_seq owned by "1c".realization.id;

