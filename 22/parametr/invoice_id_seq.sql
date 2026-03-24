create sequence parametr.invoice_id_seq;

alter sequence parametr.invoice_id_seq owner to postgres;

alter sequence parametr.invoice_id_seq owned by parametr.invoice.id;

