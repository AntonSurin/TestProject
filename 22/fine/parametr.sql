create table fine.parametr
(
    id               integer default nextval('fine.parametr_id_seq'::regclass) not null
        constraint pk_parametr_fine
            primary key,
    amount_month     integer,
    amount_day       integer,
    list_id          integer
        constraint fk_parametr_fine_name_fine
            references fine.list,
    date_begin       date,
    list_id_nvarchar varchar generated always as (convert((10)::character varying, list_id)) stored
);

alter table fine.parametr
    owner to postgres;

