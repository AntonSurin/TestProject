create sequence period.procedure_id_seq;

alter sequence period.procedure_id_seq owner to postgres;

alter sequence period.procedure_id_seq owned by period.procedure.id;

