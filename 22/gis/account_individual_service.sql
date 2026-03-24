create table gis.account_individual_service
(
    id                              integer default nextval('gis.account_individual_service_id_seq'::regclass) not null
        constraint pk_account_individual_service
            primary key,
    account_individual_service_guid uuid,
    account_id                      integer                                                                    not null,
    sublist_id                      integer                                                                    not null,
    date_begin                      date                                                                       not null,
    date_end                        date                                                                       not null,
    file_upload_id                  uuid,
    file_name                       varchar(256),
    file_hash                       varchar(100),
    date_begin_gis                  date,
    date_end_gis                    date,
    file_upload_id_gis              uuid,
    is_deleted                      boolean,
    gis_file_id                     integer
        constraint fk_account_individual_service_file_data
            references gis.file_data
);

alter table gis.account_individual_service
    owner to postgres;

