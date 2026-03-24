create table fine.history_full
(
    id               integer default nextval('fine.history_full_id_seq'::regclass) not null
        constraint pk_history_full
            primary key,
    refinancing_rate numeric(4, 2)                                                 not null,
    date_begin       date                                                          not null,
    date_end         date
);

alter table fine.history_full
    owner to postgres;

