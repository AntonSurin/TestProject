create table parametr.flat
(
    id          integer default nextval('parametr.flat_id_seq'::regclass) not null
        constraint pk_p_apartment
            primary key,
    flat_id     integer                                                   not null
        constraint fk_p_apartment_apartment
            references adress.flat
            on update cascade on delete cascade,
    parametr_id integer                                                   not null
        constraint fk_p_apartment_pl_apartment
            references parametr.pl_flat
            on update cascade on delete cascade,
    value       varchar(200),
    date_begin  date,
    date_end    date
);

alter table parametr.flat
    owner to postgres;

create index flat_idx_date_end
    on parametr.flat (date_end) include (flat_id, parametr_id, value, date_begin);

create index flat_ix_flat_flat_id
    on parametr.flat (flat_id);

create index flat_ix_flat_parametr_id
    on parametr.flat (parametr_id, flat_id, date_begin) include (value);

