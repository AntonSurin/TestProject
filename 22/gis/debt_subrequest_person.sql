create table gis.debt_subrequest_person
(
    id                 integer default nextval('gis.debt_subrequest_person_id_seq'::regclass) not null
        constraint pk_debt_subrequest_person
            primary key,
    subrequest_id      integer
        constraint fk_debt_request_person_data_debt_subrequest_data
            references gis.debt_subrequest_data,
    first_name         varchar(255)                                                           not null,
    last_name          varchar(255)                                                           not null,
    middlename         varchar(255),
    snils              varchar(11),
    document_type_code varchar(20),
    document_type_guid uuid,
    document_series    varchar(255),
    document_number    varchar(255),
    debt_address_id    integer
);

alter table gis.debt_subrequest_person
    owner to postgres;

