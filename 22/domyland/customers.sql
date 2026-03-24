create table domyland.customers
(
    id            integer default nextval('domyland.customers_id_seq'::regclass) not null
        constraint pk_customers
            primary key,
    contragent_id integer                                                        not null,
    domyland_id   uuid                                                           not null,
    status        boolean                                                        not null
);

alter table domyland.customers
    owner to postgres;

