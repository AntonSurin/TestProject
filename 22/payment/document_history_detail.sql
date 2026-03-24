create table payment.document_history_detail
(
    id                integer default nextval('payment.document_history_detail_id_seq'::regclass) not null
        constraint pk__document__3214ec27f1ebb215
            primary key,
    history_id        integer                                                                     not null
        constraint fk_document_history_detail_payment_document_history
            references payment.document_history
            on delete cascade,
    account_id        integer                                                                     not null
        constraint fk_document_history_detail_adress_account
            references adress.account,
    sublist_id        integer                                                                     not null
        constraint fk_document_history_detail_utility_sublist
            references utility.sublist,
    source_sublist_id integer                                                                     not null
        constraint fk_doc_history_detail_source_sublist_utility_sublist
            references utility.sublist,
    sum               numeric(9, 2)                                                               not null
);

alter table payment.document_history_detail
    owner to postgres;

create index document_history_detail_pay_doc_hist_detail_hist_id
    on payment.document_history_detail (history_id) include (id, sublist_id, sum);

