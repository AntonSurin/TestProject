create table domyland.counter
(
    id          integer default nextval('domyland.counter_id_seq'::regclass) not null
        constraint pk_counter_1
            primary key,
    counter_id  integer                                                      not null,
    domyland_id uuid                                                         not null,
    status      boolean                                                      not null
);

alter table domyland.counter
    owner to postgres;

