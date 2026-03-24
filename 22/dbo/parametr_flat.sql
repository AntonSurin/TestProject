create table dbo.parametr_flat
(
    code_h         varchar(9),
    code_f         varchar(10),
    house_id       integer,
    flat_id        integer,
    parametr_ellis varchar(10),
    parametr_name  varchar(10),
    value          varchar(255),
    string_value   varchar(255),
    date_begin     date
);

alter table dbo.parametr_flat
    owner to postgres;

create index parametr_flat_idx_parametr_flat
    on dbo.parametr_flat (flat_id, parametr_name) include (value);

