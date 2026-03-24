create table bank.bank_exchange_to_batch
(
    id                        integer default nextval('bank.bank_exchange_to_batch_id_seq'::regclass) not null
        constraint pk_bank_bank_exchange_to_batch
            primary key,
    batch_id                  integer                                                                 not null
        constraint fk_bank_exchange_to_batch_batch
            references payment.batch
            on delete cascade,
    bank_exchange_document_id integer                                                                 not null
        constraint fk_bank_exchange_to_batch_document_exchange
            references bank.document_exchange
            on delete cascade
);

alter table bank.bank_exchange_to_batch
    owner to postgres;

