create table rso.configuration
(
    house_id integer not null
        constraint pk_configuration_1
            primary key
        constraint fk_configuration_house
            references adress.house
);

alter table rso.configuration
    owner to postgres;

