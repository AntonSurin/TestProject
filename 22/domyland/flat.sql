create table domyland.flat
(
    id          integer default nextval('domyland.flat_id_seq'::regclass) not null
        constraint pk_flat
            primary key,
    flat_id     integer                                                   not null,
    domyland_id uuid                                                      not null,
    status      boolean                                                   not null,
    is_upload   boolean default true                                      not null
);

alter table domyland.flat
    owner to postgres;

