create sequence report.table_parametr_id_seq;

alter sequence report.table_parametr_id_seq owner to postgres;

alter sequence report.table_parametr_id_seq owned by report.table_parametr.id;

