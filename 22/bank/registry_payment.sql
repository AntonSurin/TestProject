create table bank.registry_payment
(
    id                integer default nextval('bank.registry_payment_id_seq'::regclass) not null
        constraint pk_registry_payment
            primary key,
    registry_batch_id integer                                                           not null
        constraint fk_registry_payment_registry_batch
            references bank.registry_batch
            on delete cascade,
    payment_id        integer
        constraint fk_registry_payment_payment_list
            references payment.list
            on delete cascade,
    is_error          boolean                                                           not null,
    person_data       varchar(500),
    date              date,
    account_name      varchar(20),
    payment_type      smallint,
    fee               numeric(9, 2),
    sum               numeric(12, 2)                                                    not null
);

alter table bank.registry_payment
    owner to postgres;

create unique index registry_payment_idx_bank_reg_pay_unique_pay_id
    on bank.registry_payment (payment_id);

create index registry_payment_idx_registry_payment_registry_batch_id
    on bank.registry_payment (registry_batch_id) include (fee);

