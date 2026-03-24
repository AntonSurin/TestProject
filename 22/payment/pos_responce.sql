create table payment.pos_responce
(
    id                 integer default nextval('payment.pos_responce_id_seq'::regclass) not null
        constraint pk_pos_responce
            primary key,
    operation_code     integer                                                          not null,
    payment_id         integer                                                          not null,
    terminal_id        varchar(15)                                                      not null,
    authorization_code varchar(8),
    reference_number   varchar(18),
    date_time_host     date,
    terminal_date_time date,
    response_code_host varchar(3),
    trx_id             integer,
    terminal_trx_id    integer,
    status             integer                                                          not null,
    text_response      varchar(100),
    pan                varchar(19)
);

alter table payment.pos_responce
    owner to postgres;

