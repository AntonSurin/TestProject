create table payment.sync_outbound_registry
(
    id             integer default nextval('payment.sync_outbound_registry_id_seq'::regclass) not null
        constraint pk_sync_outbound_registry
            primary key,
    file_id        integer                                                                    not null,
    sync_date      date                                                                       not null,
    batch_guid     uuid,
    bank_name      varchar(200),
    file_name      varchar(200),
    date           date,
    bik            varchar(9),
    rs             varchar(20),
    payment_counts integer                                                                    not null,
    sum            numeric(11, 2)                                                             not null,
    to_pay_sum     numeric(11, 2)                                                             not null
);

alter table payment.sync_outbound_registry
    owner to postgres;

