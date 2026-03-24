create table exchange.ftp_log
(
    id   integer default nextval('exchange.ftp_log_id_seq'::regclass) not null
        constraint pk_exchange_ftp
            primary key,
    date date    default now(),
    name text
);

alter table exchange.ftp_log
    owner to postgres;

