create table law.payer
(
    folder_id  integer not null
        constraint pk_payer_1
            primary key
        constraint fk_payer_folder
            references law.folder
            on delete cascade,
    surname    varchar(200),
    name       varchar(200),
    middlename varchar(200),
    series     varchar(10),
    number     varchar(10),
    is_by_name text,
    date       date,
    adress     text,
    phone      varchar(50),
    email      varchar(100)
);

alter table law.payer
    owner to postgres;

