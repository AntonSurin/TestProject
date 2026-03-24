create table payment.document_history
(
    id                    integer default nextval('payment.document_history_id_seq'::regclass) not null
        constraint pk__document__3214ec27aad6b697
            primary key,
    closed_document_id    integer                                                              not null
        constraint fk_document_history_closed_payment_document
            references payment.document,
    closed_by_document_id integer                                                              not null
        constraint fk_document_history_closed_by_payment_document
            references payment.document,
    sum                   numeric(9, 2)                                                        not null
);

alter table payment.document_history
    owner to postgres;

create index document_history_pay_doc_hist_clos_by_doc_id
    on payment.document_history (closed_by_document_id) include (id, closed_document_id, sum);

create index document_history_pay_doc_hist_clos_doc_id
    on payment.document_history (closed_document_id) include (id, closed_by_document_id, sum);

