create sequence gis.doi_payment_id_seq;

alter sequence gis.doi_payment_id_seq owner to postgres;

alter sequence gis.doi_payment_id_seq owned by gis.doi_payment.id;

