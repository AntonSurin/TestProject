create table counter.closed_verification_date
(
    id                    integer default nextval('counter.closed_verification_date_id_seq'::regclass) not null
        constraint pk_closed_verification_date
            primary key,
    counter_id            integer                                                                      not null,
    period_id             integer                                                                      not null,
    verification_interval integer,
    verification_date     date,
    failure_date          date,
    sublist_id            integer,
    account_id            integer,
    value                 numeric(13, 5),
    c_value               numeric(13, 5),
    flow_type_id          smallint,
    flow_date             date,
    close_type            varchar(50)
);

alter table counter.closed_verification_date
    owner to postgres;

