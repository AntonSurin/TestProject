create table eco.act_of_complite
(
    id                   integer default nextval('eco.act_of_complite_id_seq'::regclass) not null
        constraint pk_eco_act_of_complite
            primary key,
    house_id             integer                                                         not null
        constraint fk_eco_act_of_complite_house_characteristic_house_id
            references house.characteristic
            on delete cascade,
    period_id            integer,
    year_plan_id         integer                                                         not null
        constraint fk_eco_act_of_complite_year_plan_eco_year_plan
            references eco.year_plan
            on delete cascade,
    number               text,
    date_begin           timestamp(3)                                                    not null,
    report_period_guid   uuid,
    guid                 uuid,
    area                 numeric(18, 2),
    date_load_gis_act    timestamp(3),
    user_id_load_gis_act integer,
    is_delete_work       boolean
);

alter table eco.act_of_complite
    owner to postgres;

