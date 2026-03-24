create table fine.rate
(
    id                      integer default nextval('fine.rate_id_seq'::regclass) not null
        constraint pk_rate_fine
            primary key,
    refinancing_rate        numeric(4, 2),
    part_refinancing_rate31 numeric(5),
    part_refinancing_rate60 numeric(5),
    part_refinancing_rate91 numeric(5),
    date_begin              date,
    list_id                 integer                                               not null
        constraint fk_rate_fine_names_fine
            references fine.list,
    free_days               integer default 0                                     not null,
    list_id_nvarchar        varchar generated always as (convert((10)::character varying, list_id)) stored,
    result31                numeric generated always as (COALESCE(convert("numeric"((10)::numeric, 3), round(
            (refinancing_rate / NULLIF(part_refinancing_rate31, (0)::numeric)), 8)), 0.0)) stored,
    result60                numeric generated always as (COALESCE(convert("numeric"((10)::numeric, 3), round(
            (refinancing_rate / NULLIF(part_refinancing_rate60, (0)::numeric)), 8)), 0.0)) stored,
    result91                numeric generated always as (COALESCE(convert("numeric"((10)::numeric, 3), round(
            (refinancing_rate / NULLIF(part_refinancing_rate91, (0)::numeric)), 8)), 0.0)) stored
);

alter table fine.rate
    owner to postgres;

create unique index rate_ix_rate_fine_date
    on fine.rate (id);

