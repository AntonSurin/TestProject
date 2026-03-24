create sequence gis.notification_payment_document_id_seq;

alter sequence gis.notification_payment_document_id_seq owner to postgres;

alter sequence gis.notification_payment_document_id_seq owned by gis.notification_payment_document.id;

