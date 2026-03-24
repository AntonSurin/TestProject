create table domyland.units
(
    id            integer default nextval('domyland.units_id_seq'::regclass) not null
        constraint pk_units
            primary key,
    unit_id       integer                                                    not null,
    domyland_code integer
);

alter table domyland.units
    owner to postgres;

