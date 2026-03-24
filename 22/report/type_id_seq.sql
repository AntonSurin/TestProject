create sequence report.type_id_seq;

alter sequence report.type_id_seq owner to postgres;

alter sequence report.type_id_seq owned by report.type.id;

