create table domyland.payment_documents
(
    id                      integer default nextval('domyland.payment_documents_id_seq'::regclass) not null
        constraint pk_payment_documents
            primary key,
    account_id              integer                                                                not null,
    period_id               integer                                                                not null,
    sublist_id              integer                                                                not null,
    sum                     numeric(18, 2),
    status                  boolean                                                                not null,
    calculate_upload_status boolean                                                                not null
);

alter table domyland.payment_documents
    owner to postgres;

