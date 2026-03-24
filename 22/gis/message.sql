create table gis.message
(
    id                      integer default nextval('gis.message_id_seq'::regclass) not null
        constraint pk_gis_message
            primary key,
    message_guid            uuid                                                    not null,
    response_guid           uuid,
    created_date            timestamp(3)                                            not null,
    sended_date             timestamp(3),
    get_result_date         timestamp(3),
    status                  integer                                                 not null,
    destination             integer,
    request_type            varchar(250),
    save_path               varchar(250),
    error_text              text,
    error_code              varchar(11),
    operation_id            integer
        constraint fk_message_operations_list
            references gis.operations_list
            on delete cascade,
    org_ppa_guid            varchar(50),
    session_id              integer,
    organization_setting_id integer
);

alter table gis.message
    owner to postgres;

