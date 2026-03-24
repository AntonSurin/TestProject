create table payment.list
(
    id                integer  default nextval('payment.list_id_seq'::regclass) not null
        constraint pk_list
            primary key,
    batch_id          integer                                                   not null
        constraint fk_list_batch
            references payment.batch,
    date              date                                                      not null,
    sum               numeric(15, 2)                                            not null,
    account_id        integer                                                   not null
        constraint fk_list_account
            references adress.account,
    type_id           smallint default 0                                        not null
        constraint fk_list_type_pay
            references payment.type,
    is_print_check    boolean  default false,
    payment_type      smallint default 0,
    period_id         integer                                                   not null
        constraint fk_list_period
            references period.list,
    payment_period_id integer
        constraint fk_list_payment_period
            references period.list,
    unique_number     varchar(32),
    guid              uuid,
    status            smallint default 0,
    check_type        smallint,
    service_guid      uuid     default gen_random_uuid(),
    check_status      smallint default 0                                        not null,
    upload_number     integer
        constraint fk_payment_list_upload_number
            references payment.upload_info,
    print_date        timestamp(6),
    registred_date    timestamp(6),
    cashless_payment  boolean  default false                                    not null,
    created_at        timestamp(6),
    session_id        integer,
    return_basis_id   integer
);

alter table payment.list
    owner to postgres;

create unique index list_ak_service_guid
    on payment.list (service_guid);

create index list_idx_account_id
    on payment.list (account_id, period_id, type_id) include (batch_id, date, sum);

create index list_idx_batch_id
    on payment.list (batch_id, period_id, type_id) include (account_id, date, sum);

create index list_idx_invoice_last_payment
    on payment.list (period_id, type_id) include (account_id, date, sum);

