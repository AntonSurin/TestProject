create table portal.logs
(
    id         integer default nextval('portal.logs_id_seq'::regclass) not null
        constraint pk__logs__3214ec070639a09d
            primary key,
    send_model text,
    date_time  timestamp(3),
    error      text
);

alter table portal.logs
    owner to postgres;

