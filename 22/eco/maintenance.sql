create table eco.maintenance
(
    id                 integer default nextval('eco.maintenance_id_seq'::regclass) not null
        constraint pk_maintenance
            primary key,
    period_id          integer                                                     not null,
    house_id           integer                                                     not null
        constraint fk_eco_maintenance_house
            references adress.house,
    profit             numeric(9, 2),
    in_balance         numeric(9, 2)                                               not null,
    balance_by_content numeric(9, 2),
    year               integer,
    period_end_id      integer
);

alter table eco.maintenance
    owner to postgres;

