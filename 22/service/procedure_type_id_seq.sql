create sequence service.procedure_type_id_seq;

alter sequence service.procedure_type_id_seq owner to postgres;

alter sequence service.procedure_type_id_seq owned by service.procedure_type.id;

