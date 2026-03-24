create table counter.flat
(
    flat_id    integer not null
        constraint fk_apart_counter_test
            references adress.flat
            on update cascade,
    counter_id integer not null
        constraint fk_flat_list
            references counter.list
);

alter table counter.flat
    owner to postgres;

