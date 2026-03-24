create table sms.batch
(
    id               integer default nextval('sms.batch_id_seq'::regclass) not null
        constraint pk_batch
            primary key,
    guid             uuid                                                  not null,
    name             varchar(50)                                           not null,
    message          varchar(360)                                          not null,
    date_created     date                                                  not null,
    preliminary_cost numeric(9, 2),
    date_send        date,
    sms_count        integer,
    cost             numeric(9, 2),
    success          integer,
    error            integer default 0,
    status           smallint,
    is_translit      boolean                                               not null
);

alter table sms.batch
    owner to postgres;

