create table adress.settlement_type
(
    id         integer not null
        constraint pk_settlement_type
            primary key,
    name       varchar(50),
    short_name varchar(10)
);

alter table adress.settlement_type
    owner to postgres;

