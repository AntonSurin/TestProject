create table gis.debt_subrequest_person_document_hash
(
    id                 integer default nextval('gis.debt_subrequest_person_document_hash_id_seq'::regclass) not null
        constraint pk_debt_subrequest_person_document_hash
            primary key,
    sub_request_id     integer                                                                              not null
        constraint fk_debt_subrequest_person_doc_hash_debt_subrequest_person
            references gis.debt_subrequest_data
            on delete cascade,
    document_id        integer                                                                              not null,
    document_upload_id varchar(50),
    document_hash      varchar(64)
);

alter table gis.debt_subrequest_person_document_hash
    owner to postgres;

