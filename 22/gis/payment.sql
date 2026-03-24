create table gis.payment
(
    id               integer default nextval('gis.payment_id_seq'::regclass) not null
        constraint pk_payment_1
            primary key,
    account_id       integer                                                 not null,
    payment_id       integer,
    date             timestamp(3)                                            not null,
    date_load_to_gis timestamp(3),
    sum              numeric(13, 2)                                          not null,
    unique_number    varchar(32),
    guid             uuid,
    status           integer,
    error_text       varchar(300),
    service_id       varchar(15),
    batch_id         integer,
    period_id        integer
);

alter table gis.payment
    owner to postgres;

