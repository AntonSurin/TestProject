create table dbo.adress
(
    city          varchar(100),
    street        varchar(100),
    house_number  varchar(10),
    name_korpus   varchar(50),
    korpus        varchar(10),
    liter         varchar(10),
    number_group  varchar(20),
    number_flat   varchar(10),
    full_adress   varchar(255),
    account_name  varchar(9),
    code_h        varchar(10),
    code_f        varchar(10),
    street_id     integer,
    house_id      integer,
    flat_id       integer,
    password_site varchar(10)
);

alter table dbo.adress
    owner to postgres;

