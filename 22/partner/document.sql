create table partner.document
(
    id          integer default nextval('partner.document_id_seq'::regclass) not null
        constraint pk_contract_2
            primary key,
    provider_id integer                                                      not null
        constraint fk_document_provider
            references utility.provider
            on delete cascade,
    guid        uuid,
    name        varchar(100)
);

alter table partner.document
    owner to postgres;

