create table contragent.info
(
    contragent_id       integer not null
        constraint pk_info
            primary key
        constraint fk_info_list
            references contragent.list
            on delete cascade,
    date_birth          date,
    date_death          date,
    place_birth         varchar(500),
    kind_id             integer,
    series              varchar(100),
    number              varchar(100),
    date                date,
    code                varchar(10),
    is_by_id            integer,
    before_living_place varchar(500),
    location            varchar(500),
    legal_address       varchar(500),
    reg_adress          varchar(500)
);

alter table contragent.info
    owner to postgres;

