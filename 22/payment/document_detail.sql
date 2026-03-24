create table payment.document_detail
(
    id                  integer default nextval('payment.document_detail_id_seq'::regclass) not null
        constraint pk_payment_document_detail
            primary key,
    payment_document_id integer                                                             not null
        constraint fk_document_detail_document
            references payment.document
            on delete cascade,
    sublist_id          integer                                                             not null
        constraint fk_document_detail_utility_sublist
            references utility.sublist,
    sum                 numeric(9, 2)                                                       not null,
    account_id          integer                                                             not null
        constraint fk_document_detail_adress_account
            references adress.account
);

alter table payment.document_detail
    owner to postgres;

create index document_detail_pay_doc_detail_pay_doc_id
    on payment.document_detail (payment_document_id) include (id, sublist_id, sum);

