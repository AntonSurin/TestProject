create table eco.default_price
(
    id                   integer default nextval('eco.default_price_id_seq'::regclass) not null
        constraint pk_eco_default_price
            primary key,
    organization_work_id integer
        constraint fk_eco_default_price_eco_org_work_org_work_id
            references eco.organization_work,
    name                 varchar(50),
    date_begin           timestamp(3)                                                  not null,
    price                numeric(18, 4),
    price_list_id        integer
        constraint fk_default_price_work_pricelist
            references eco.work_pricelist
);

alter table eco.default_price
    owner to postgres;

