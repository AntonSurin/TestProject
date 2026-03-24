create sequence gis.payment_id_seq;

alter sequence gis.payment_id_seq owner to postgres;

alter sequence gis.payment_id_seq owned by gis.payment.id;

