create table "1c".realization
(
    id               integer default nextval('"1c".realization_id_seq'::regclass) not null
        constraint pk_realization
            primary key,
    period_id        integer                                                      not null
        constraint fk_realization_list
            references period.list
            on update cascade,
    house_id         integer                                                      not null
        constraint fk_realization_house
            references adress.house
            on update cascade,
    realization_guid uuid,
    contract_guid    uuid
);

alter table "1c".realization
    owner to postgres;

