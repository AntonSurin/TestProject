create table dbo.parametr_house
(
    code_h         varchar(9),
    parametr_ellis varchar(10),
    parametr_name  varchar(20),
    value          varchar(255),
    string_value   varchar(255),
    date_begin     date,
    house_id       integer
);

alter table dbo.parametr_house
    owner to postgres;

