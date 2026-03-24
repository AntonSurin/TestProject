create table counter.house
(
    house_id   integer not null
        constraint fk_counter_house_house
            references adress.house
            on update cascade,
    counter_id integer not null
        constraint fk_counter_house_list
            references counter.list
            on update cascade on delete cascade,
    constraint pk_house_counter
        primary key (house_id, counter_id)
);

alter table counter.house
    owner to postgres;

