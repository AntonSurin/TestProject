create sequence utility.unit_id_seq;

alter sequence utility.unit_id_seq owner to postgres;

alter sequence utility.unit_id_seq owned by utility.unit.id;

