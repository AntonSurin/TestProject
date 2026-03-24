create table adress.house
(
    id                       integer default nextval('adress.house_id_seq'::regclass) not null
        constraint pk_house
            primary key,
    street_id                integer                                                  not null
        constraint fk_house_street
            references adress.street
            on update cascade,
    inner_city_district_id   integer default 0                                        not null
        constraint fk_house_inner_city_district
            references adress.inner_city_district,
    house_type_id            smallint                                                 not null
        constraint fk_house_sprav_type_house
            references adress.house_type
            on update cascade,
    house_kind_id            smallint                                                 not null
        constraint fk_house_sprav_vid_house
            references adress.house_kind
            on update cascade,
    territory_id             integer                                                  not null
        constraint fk_house_territory
            references adress.territory,
    index                    varchar(6),
    number                   varchar(10),
    korpus                   varchar(10),
    work_id                  integer
        constraint fk_house_list
            references organization.list,
    work_counting_id         integer
        constraint fk_house_counting2
            references organization.counting,
    organization_id          integer
        constraint fk_house_list1
            references organization.list,
    organization_counting_id integer
        constraint fk_house_counting1
            references organization.counting,
    order_id                 integer,
    hash                     varchar(50),
    address_parser_guid      uuid
);

alter table adress.house
    owner to postgres;

create index house_idx_house_id
    on adress.house (id) include (work_id, work_counting_id, organization_id, organization_counting_id);

create index house_ix_house_house_kind_id
    on adress.house (house_kind_id);

create index house_ix_house_house_type_id
    on adress.house (house_type_id);

create index house_ix_house_street_id
    on adress.house (street_id) include (house_type_id, house_kind_id, territory_id, number, korpus);

create index house_ix_house_territory_id
    on adress.house (territory_id);

