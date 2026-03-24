create table house.account
(
    id                      integer default nextval('house.account_id_seq'::regclass) not null
        constraint pk_account_6
            primary key,
    account_id              integer                                                   not null
        constraint fk_adress_account_id
            references adress.account
            on delete cascade,
    close_reason_id         integer
        constraint fk_house_account_gis_book_close_reason_id
            references gis.book,
    close_date              timestamp(6),
    description             varchar(500),
    flat_id                 integer                                                   not null
        constraint fk_house_account_house_flat_flat_id
            references house.flat
            on delete cascade,
    account_guid            uuid,
    account_name            varchar(20),
    unique_number           varchar(10),
    service_id              varchar(13),
    creation_date           timestamp(6),
    living_persons_number   integer,
    total_square            numeric(18, 2),
    residential_square      numeric(18, 2),
    heated_area             numeric(18, 2),
    share_percent           numeric(18, 2),
    is_special_kp           boolean default false,
    is_close_account        boolean,
    contract_version_guid   uuid,
    organization_setting_id integer
        constraint fk_house_account_gis_organization_settings
            references gis.organization_settings
            on delete cascade
);

alter table house.account
    owner to postgres;

create index account_ix_account_service_id
    on house.account (service_id);

create index account_ix_account_unique_number
    on house.account (unique_number);

create index account_ix_close_reason_id
    on house.account (close_reason_id);

create index account_ix_flat_id
    on house.account (flat_id);

