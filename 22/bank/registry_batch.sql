create table bank.registry_batch
(
    id                 integer default nextval('bank.registry_batch_id_seq'::regclass) not null
        constraint pk_registry_batch
            primary key,
    period_id          integer                                                         not null
        constraint fk_registr_batch_period_list
            references period.list,
    batch_id           integer                                                         not null
        constraint fk_registr_batch_payment_batch
            references payment.batch
            on delete cascade,
    bank_id            integer                                                         not null
        constraint fk_registr_batch_bank_list
            references bank.list,
    is_error           boolean                                                         not null,
    batch_guid         uuid,
    fee                numeric(9, 2),
    sum                numeric(12, 2)                                                  not null,
    file_name          varchar(100)                                                    not null,
    sync_date          timestamp(6),
    import_date        timestamp(3),
    is_online_exchange boolean
);

alter table bank.registry_batch
    owner to postgres;

create unique index registry_batch_idx_bank_registry_batch_unique_batch_id
    on bank.registry_batch (batch_id);

create index registry_batch_idx_registry_batch_batch_id
    on bank.registry_batch (batch_id) include (fee);

