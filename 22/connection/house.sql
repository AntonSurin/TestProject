create table connection.house
(
    id            integer default nextval('connection.house_id_seq'::regclass) not null
        constraint pk_connection_house
            primary key,
    house_id      integer                                                      not null
        constraint fk_connection_house
            references adress.house
            on delete cascade,
    connection_id integer                                                      not null
        constraint fk_connection_house_list
            references connection.list
            on delete cascade
);

alter table connection.house
    owner to postgres;

