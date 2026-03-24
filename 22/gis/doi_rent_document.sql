create table gis.doi_rent_document
(
    id            integer default nextval('gis.doi_rent_document_id_seq'::regclass) not null
        constraint pk_doi_rent_document
            primary key,
    doi_id        integer                                                           not null
        constraint fk_doi_rent_document_doi_contract_data
            references gis.doi_contract_data,
    guid          uuid,
    protocol_num  varchar(50),
    protocol_date timestamp(6),
    group_rent_id integer
);

alter table gis.doi_rent_document
    owner to postgres;

