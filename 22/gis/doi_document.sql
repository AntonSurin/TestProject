create table gis.doi_document
(
    id          integer default nextval('gis.doi_document_id_seq'::regclass) not null
        constraint pk_doi_document
            primary key,
    doi_id      integer                                                      not null
        constraint fk_doi_document_doi_contract_data
            references gis.doi_contract_data,
    rent_id     integer
        constraint fk_doi_document_doi_rent_document
            references gis.doi_rent_document,
    name        varchar(200),
    description varchar(200),
    guid        uuid                                                         not null,
    hash        varchar(100)
);

alter table gis.doi_document
    owner to postgres;

