create table dbo.new_house
(
    type_flat             varchar(50),
    flat_name             varchar(50),
    et                    varchar(50),
    dol_sobs              varchar(50),
    osq                   varchar(50),
    kind_id               varchar(50),
    series_doc            varchar(50),
    date_doc              varchar(50),
    surname               varchar(50),
    name                  varchar(50),
    middlename            varchar(50),
    house_id              integer,
    flat_id               integer,
    account_id            integer,
    contragent_id         integer,
    contragent_account_id integer
);

alter table dbo.new_house
    owner to postgres;

