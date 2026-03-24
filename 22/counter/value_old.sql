create table counter.value_old
(
    id           bigserial,
    counter_id   integer        not null,
    value        numeric(13, 5) not null,
    c_value      numeric(13, 5) not null,
    date         date           not null,
    flow_type_id smallint       not null
);

alter table counter.value_old
    owner to postgres;

