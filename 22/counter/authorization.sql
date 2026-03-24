create table counter."authorization"
(
    id               integer default nextval('counter.authorization_id_seq'::regclass) not null
        constraint pk_counter_authorization
            primary key,
    house_id         integer
        constraint fk_counter_authorization_house
            references adress.house,
    url              varchar(50),
    login            varchar(50),
    password         varchar(50),
    automated_system smallint
);

alter table counter."authorization"
    owner to postgres;

