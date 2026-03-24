create sequence report.ftp_id_seq;

alter sequence report.ftp_id_seq owner to postgres;

alter sequence report.ftp_id_seq owned by report.ftp.id;

