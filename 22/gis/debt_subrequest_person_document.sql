create table gis.debt_subrequest_person_document
(
    id                   integer default nextval('gis.debt_subrequest_person_document_id_seq'::regclass) not null
        constraint pk_debt_subrequest_person_document
            primary key,
    subrequest_person_id integer                                                                         not null
        constraint fk_debt_subrequest_person_doc_debt_subrequest_person_data
            references gis.debt_subrequest_person
            on delete cascade,
    document_type_code   varchar(20)                                                                     not null,
    document_type_guid   uuid                                                                            not null,
    computer_name        varchar(15)                                                                     not null,
    document_path        varchar(255)                                                                    not null,
    document_upload_id   varchar(50),
    document_hash        varchar(64)
);

alter table gis.debt_subrequest_person_document
    owner to postgres;

