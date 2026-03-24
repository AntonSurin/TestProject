create table gis.account_all_data
(
    account_id              integer not null
        constraint pk_account_all_data
            primary key,
    creation_date           timestamp(3),
    residential_square      numeric(25, 4),
    heated_area             numeric(25, 4),
    total_square            numeric(25, 4),
    living_persons_number   integer,
    share_percent           numeric(18, 2),
    is_divided              boolean,
    is_legal                boolean not null,
    org_version_guid        uuid,
    surname                 varchar(256),
    first_name              varchar(256),
    patronymic              varchar(256),
    sex                     varchar(2),
    date_of_birth           timestamp(6),
    doc_type_code           varchar(20),
    doc_type_guid           uuid,
    series                  varchar(45),
    number                  varchar(45),
    isue_date               timestamp(6),
    snils                   varchar(11),
    account_reason_list_str varchar(1000)
);

alter table gis.account_all_data
    owner to postgres;

