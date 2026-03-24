create sequence report.custom_report_id_seq;

alter sequence report.custom_report_id_seq owner to postgres;

alter sequence report.custom_report_id_seq owned by report.custom_report.id;

