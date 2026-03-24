create sequence report.test_table_parametr_id_seq;

alter sequence report.test_table_parametr_id_seq owner to postgres;

alter sequence report.test_table_parametr_id_seq owned by report.test_table_parametr.id;

