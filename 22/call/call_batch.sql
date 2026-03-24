create table call.call_batch
(
    id              integer default nextval('call.call_batch_id_seq'::regclass) not null
        constraint pk_call_batch
            primary key,
    batch_guid      uuid                                                        not null,
    name            varchar(50)                                                 not null,
    message         varchar(200)                                                not null,
    organization_id integer                                                     not null,
    date_create     timestamp(3)                                                not null,
    date_start      timestamp(3),
    date_end        timestamp(3),
    status          boolean                                                     not null,
    error_message   varchar(1000),
    cost            numeric(8, 2)
);

alter table call.call_batch
    owner to postgres;

