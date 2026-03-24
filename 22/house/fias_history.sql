create table house.fias_history
(
    house_id integer not null
        constraint fk_fias_history_house
            references adress.house
            on delete cascade,
    fias     uuid    not null,
    constraint pk_fias_history
        primary key (house_id, fias)
);

alter table house.fias_history
    owner to postgres;

