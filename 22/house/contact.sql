create table house.contact
(
    id       integer default nextval('house.contact_id_seq'::regclass) not null
        constraint pk_contact_2
            primary key,
    house_id integer                                                   not null
        constraint fk_contact_house
            references adress.house,
    phone    varchar(150),
    email    varchar(150),
    adress   varchar(100)
);

alter table house.contact
    owner to postgres;

