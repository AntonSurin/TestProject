create table normativ.list
(
    id           integer  default nextval('normativ.list_id_seq'::regclass) not null
        constraint pk_list_6
            primary key,
    sublist_id   integer                                                    not null
        constraint fk_list_sub_list
            references utility.sublist
            on update cascade,
    territory_id integer                                                    not null
        constraint fk_list_territory
            references adress.territory
            on update cascade,
    name         varchar(600),
    value        numeric(10, 4)                                             not null,
    date_begin   date                                                       not null,
    date_end     date,
    document     varchar(200),
    number       smallint default 0                                         not null,
    rate         numeric(5, 2),
    is_global    boolean
);

alter table normativ.list
    owner to postgres;

create index list_idx_territory_id
    on normativ.list (territory_id, sublist_id) include (value, rate, date_begin, date_end, number);

