create table house.anotation
(
    id         integer default nextval('house.anotation_id_seq'::regclass) not null
        constraint pk_anotation_1
            primary key,
    house_id   integer                                                     not null
        constraint fk_anotation_house
            references adress.house
            on update cascade,
    text       varchar(8000),
    print_text varchar(400)
);

alter table house.anotation
    owner to postgres;

create unique index anotation_ix_house_anotation
    on house.anotation (house_id);

