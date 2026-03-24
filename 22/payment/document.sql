create table payment.document
(
    id              integer  default nextval('payment.document_id_seq'::regclass) not null
        constraint pk_payment_document
            primary key,
    date            timestamp(3)                                                  not null,
    account_id      integer                                                       not null
        constraint fk_payment_document_account
            references adress.account,
    period_id       integer                                                       not null,
    payment_id      integer
        constraint fk_payment_document_to_payment_list
            references payment.list,
    sum             numeric(9, 2)                                                 not null,
    type_id         smallint                                                      not null,
    document_guid   uuid                                                          not null,
    cashless        boolean  default false                                        not null,
    check_id        integer
        constraint fk_payment_document_payment_document_check
            references payment.document_check,
    is_closed       boolean  default false                                        not null,
    unclosed_sum    numeric(9, 2)                                                 not null,
    is_manual       boolean  default true                                         not null,
    creation_reason smallint default 0                                            not null,
    session_id      integer
        constraint fk_payment_document_to_security_session
            references security.session,
    version         smallint default 1                                            not null
);

alter table payment.document
    owner to postgres;

create index document_payment_document_account_id
    on payment.document (account_id, is_closed) include (id, date, period_id, payment_id, sum, type_id, document_guid, cashless, check_id, unclosed_sum, is_manual);

create index document_payment_document_check_id
    on payment.document (check_id);

create index document_payment_document_payment_id
    on payment.document (payment_id) include (check_id);

create index document_payment_document_period_id
    on payment.document (period_id);

