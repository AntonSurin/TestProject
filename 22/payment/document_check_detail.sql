create table payment.document_check_detail
(
    id         integer default nextval('payment.document_check_detail_id_seq'::regclass) not null
        constraint pk_payment_document_check_detail
            primary key,
    check_id   integer                                                                   not null
        constraint fk_payment_document_check_detail_check
            references payment.document_check
            on delete cascade,
    sublist_id integer                                                                   not null,
    sum        numeric(9, 2)                                                             not null
);

alter table payment.document_check_detail
    owner to postgres;

create index document_check_detail_pay_doc_check_detail_check_id
    on payment.document_check_detail (check_id) include (id, sublist_id, sum);

