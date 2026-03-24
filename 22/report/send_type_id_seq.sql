create sequence report.send_type_id_seq;

alter sequence report.send_type_id_seq owner to postgres;

alter sequence report.send_type_id_seq owned by report.send_type.id;

