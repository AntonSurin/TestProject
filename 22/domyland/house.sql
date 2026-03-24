create table domyland.house
(
    id                integer default nextval('domyland.house_id_seq'::regclass) not null
        constraint pk_house_1
            primary key,
    house_id          integer                                                    not null,
    domyland_id       uuid                                                       not null,
    domyland_inner_id integer,
    status            boolean                                                    not null
);

alter table domyland.house
    owner to postgres;

