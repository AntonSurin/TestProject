create table parametr.catalog
(
    id           integer default nextval('parametr.catalog_id_seq'::regclass) not null
        constraint pk_directory
            primary key,
    name         varchar(100)                                                 not null,
    counter      boolean,
    pl_table     varchar(255),
    p_table      varchar(255),
    couter_table varchar(255),
    direct_table varchar(255),
    p_table_id   varchar(50),
    parent_table varchar(50)
);

alter table parametr.catalog
    owner to postgres;

