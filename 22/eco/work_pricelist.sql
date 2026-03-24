create table eco.work_pricelist
(
    id   integer default nextval('eco.work_pricelist_id_seq'::regclass) not null
        constraint pk_work_pricelist
            primary key,
    name varchar(250)                                                   not null,
    date timestamp(3)                                                   not null
);

alter table eco.work_pricelist
    owner to postgres;

