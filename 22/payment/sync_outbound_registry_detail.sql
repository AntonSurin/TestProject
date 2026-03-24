create table payment.sync_outbound_registry_detail
(
    id                   integer default nextval('payment.sync_outbound_registry_detail_id_seq'::regclass) not null
        constraint pk_sync_reg_detail
            primary key,
    outbound_registry_id integer                                                                           not null
        constraint fk_sync_outbound_registry_detail_sync_outbound_registry
            references payment.sync_outbound_registry
            on delete cascade,
    group_id             integer,
    date                 date                                                                              not null,
    account_name         varchar(15),
    service_guid         uuid,
    sum                  numeric(9, 2)                                                                     not null,
    to_pay               numeric(9, 2)                                                                     not null,
    fee                  numeric(9, 2)                                                                     not null
);

alter table payment.sync_outbound_registry_detail
    owner to postgres;

