create sequence utility.warnings_id_seq;

alter sequence utility.warnings_id_seq owner to postgres;

alter sequence utility.warnings_id_seq owned by utility.warnings.id;

