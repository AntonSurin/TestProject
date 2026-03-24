create table documents.payment_document
(
    id            integer default nextval('documents.payment_document_id_seq'::regclass) not null
        constraint pk_payment_document
            primary key,
    period_id     integer                                                                not null,
    account_id    integer                                                                not null,
    document_type integer                                                                not null,
    guid          uuid,
    unique_number varchar(36),
    date_create   timestamp(3)                                                           not null,
    total         numeric(18, 2)                                                         not null,
    state         integer                                                                not null,
    error         varchar(8000),
    group_id      integer
);

alter table documents.payment_document
    owner to postgres;

create index payment_document_idx_state
    on documents.payment_document (period_id, state) include (account_id, group_id);

create index payment_document_ix_payment_document
    on documents.payment_document (period_id, account_id);

