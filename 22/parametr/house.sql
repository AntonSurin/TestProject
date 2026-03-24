create table parametr.house
(
    id          integer default nextval('parametr.house_id_seq'::regclass) not null
        constraint pk_p_house
            primary key,
    house_id    integer                                                    not null
        constraint fk_p_house_house
            references adress.house
            on update cascade on delete cascade,
    parametr_id integer                                                    not null
        constraint fk_p_house_pl_house
            references parametr.pl_house
            on update cascade on delete cascade,
    value       varchar(200),
    date_begin  date,
    date_end    date
);

alter table parametr.house
    owner to postgres;

create index house_ix_house_house_id
    on parametr.house (house_id, parametr_id, date_begin) include (value);

create index house_ix_house_parametr_id
    on parametr.house (parametr_id, house_id, date_begin) include (value);

create index house_ix_parametr_date_end
    on parametr.house (parametr_id, date_end) include (house_id, value, date_begin);

