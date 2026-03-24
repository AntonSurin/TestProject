create table utility.documents
(
    id                  integer default nextval('utility.documents_id_seq'::regclass) not null
        constraint pk_documents
            primary key,
    sublist_provider_id integer                                                       not null
        constraint fk_documents_sub_list_provider
            references utility.sublist_provider
            on delete cascade,
    document_id         integer                                                       not null
        constraint fk_documents_document
            references partner.document,
    period_begin        integer                                                       not null,
    period_end          integer
);

alter table utility.documents
    owner to postgres;

