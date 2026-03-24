create table gis.notification_payment_document
(
    id                integer default nextval('gis.notification_payment_document_id_seq'::regclass) not null
        constraint pk_notification_payment_document
            primary key,
    payment_doc_id    integer                                                                       not null
        constraint fk_notification_payment_document_payment_document
            references documents.payment_document,
    guid_notification uuid                                                                          not null
);

alter table gis.notification_payment_document
    owner to postgres;

