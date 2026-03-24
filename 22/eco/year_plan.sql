create table eco.year_plan
(
    id                          integer default nextval('eco.year_plan_id_seq'::regclass) not null
        constraint pk_eco_year_plan
            primary key,
    house_id                    integer
        constraint fk_eco_year_plant_house_characteristic_house_id
            references house.characteristic,
    period_id                   integer,
    period_end_id               integer,
    work_year                   integer,
    act_num                     varchar(15),
    act_date                    date,
    contract_number             varchar(15),
    is_approved                 boolean,
    date_begin                  timestamp(3),
    work_list_guid              uuid,
    contract_guid               uuid,
    is_gis_approved             boolean,
    is_create_gis               boolean,
    is_for_load_gis             boolean,
    status_gis                  integer,
    area                        numeric(18, 2),
    date_load_gis_year_works    timestamp(3),
    user_id_load_gis_year_works integer,
    date_load_gis_year_plan     timestamp(3),
    user_id_load_gis_year_plan  integer
);

alter table eco.year_plan
    owner to postgres;

