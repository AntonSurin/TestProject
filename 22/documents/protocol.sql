create table documents.protocol
(
    id              integer default nextval('documents.protocol_id_seq'::regclass) not null
        constraint pk_documents_protocol
            primary key,
    contract_id     integer                                                        not null
        constraint fk_doc_protocol_doc_contract_contract_id
            references documents.contract
            on delete cascade,
    protocol_type   integer                                                        not null,
    purchase_number varchar(255),
    name            varchar(100),
    description     varchar(500)
);

alter table documents.protocol
    owner to postgres;

create index protocol_ix_contract_id
    on documents.protocol (contract_id);

