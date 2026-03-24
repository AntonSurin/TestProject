create sequence report.mail_id_seq;

alter sequence report.mail_id_seq owner to postgres;

alter sequence report.mail_id_seq owned by report.mail.id;

