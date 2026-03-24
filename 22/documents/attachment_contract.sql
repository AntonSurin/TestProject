create table documents.attachment_contract
(
    id            integer default nextval('documents.attachment_contract_id_seq'::regclass) not null
        constraint pk_documents_attachment_contract
            primary key,
    contract_id   integer                                                                   not null
        constraint fk_doc_attach_contr_doc_contr_contr_id
            references documents.contract
            on delete cascade,
    attachment_id integer                                                                   not null
        constraint fk_doc_attach_contract_doc_attach_attach_id
            references documents.attachment
            on delete cascade
);

alter table documents.attachment_contract
    owner to postgres;

create index attachment_contract_ix_attachment_id
    on documents.attachment_contract (attachment_id);

create index attachment_contract_ix_contract_id
    on documents.attachment_contract (contract_id);

