create table gis.doi_person
(
    id             integer default nextval('gis.doi_person_id_seq'::regclass) not null
        constraint pk_doi_person
            primary key,
    surname        varchar(60),
    first_name     varchar(60),
    patronymic     varchar(60),
    snils          char(12),
    type_doc_guid  uuid,
    series_doc     varchar(20),
    number_doc     varchar(30),
    issue_date_doc timestamp(6)
);

alter table gis.doi_person
    owner to postgres;

