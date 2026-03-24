create sequence report.signature_id_seq;

alter sequence report.signature_id_seq owner to postgres;

alter sequence report.signature_id_seq owned by report.signature.id;

