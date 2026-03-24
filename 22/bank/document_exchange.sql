create table bank.document_exchange
(
    id            integer default nextval('bank.document_exchange_id_seq'::regclass) not null
        constraint pk_bank_document_exchange
            primary key,
    info_id       integer                                                            not null
        constraint fk_bank_document_exchange_bank_document_exchange_info
            references bank.document_exchange_info,
    document_type varchar(100)                                                       not null,
    number        varchar(10)                                                        not null,
    date          timestamp(6)                                                       not null,
    sum           numeric(9, 2)                                                      not null,
    target        varchar(300),
    date_received timestamp(6)                                                       not null,
    status        smallint                                                           not null,
    payer         varchar(200),
    payer_inn     varchar(100),
    payer_rs      varchar(100)                                                       not null,
    payer_kpp     varchar(100),
    recipient     varchar(200),
    recipient_inn varchar(100)                                                       not null,
    recipient_rs  varchar(100)                                                       not null,
    recipient_kpp varchar(100),
    payer_bik     varchar(9),
    recipient_bik varchar(9)
);

alter table bank.document_exchange
    owner to postgres;

