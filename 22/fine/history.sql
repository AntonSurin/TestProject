create table fine.history
(
    id               integer default nextval('fine.history_id_seq'::regclass) not null
        constraint pk_history
            primary key,
    refinancing_rate numeric(4, 2),
    date_begin       date                                                     not null,
    date_end         date
);

alter table fine.history
    owner to postgres;

