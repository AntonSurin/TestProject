create table call.call_list
(
    id              integer default nextval('call.call_list_id_seq'::regclass) not null
        constraint pk_call_list
            primary key,
    batch_id        integer                                                    not null
        constraint fk_call_list_call_batch
            references call.call_batch,
    call_guid       uuid                                                       not null,
    account_id      integer                                                    not null,
    phones          varchar(100)                                               not null,
    month           integer,
    debt            numeric(9, 2),
    sum             numeric(9, 2),
    duration        numeric(9, 2),
    cost            numeric(9, 2),
    status          integer,
    is_ended        boolean,
    last_try_status integer,
    error_message   varchar(1000),
    date_start      timestamp(3),
    date_end        timestamp(3)
);

alter table call.call_list
    owner to postgres;

