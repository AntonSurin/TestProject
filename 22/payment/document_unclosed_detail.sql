create table payment.document_unclosed_detail
(
    id                  integer default nextval('payment.document_unclosed_detail_id_seq'::regclass) not null
        constraint pk__document__3214ec27b8979b64
            primary key,
    payment_document_id integer                                                                      not null
        constraint fk_document_unclosed_detail_payment_document
            references payment.document
            on delete cascade,
    sublist_id          integer                                                                      not null,
    sum                 numeric(9, 2)                                                                not null,
    account_id          integer                                                                      not null
        constraint fk_document_unclosed_detail_adress_account
            references adress.account
);

alter table payment.document_unclosed_detail
    owner to postgres;

create index document_unclosed_detail_pay_doc_unclos_detail_pay_doc_id
    on payment.document_unclosed_detail (payment_document_id) include (id, sublist_id, sum, account_id);

