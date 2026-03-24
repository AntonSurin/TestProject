create sequence report.list_id_seq;

alter sequence report.list_id_seq owner to postgres;

alter sequence report.list_id_seq owned by report.list.id;

