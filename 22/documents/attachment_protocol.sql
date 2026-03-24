create table documents.attachment_protocol
(
    id            integer default nextval('documents.attachment_protocol_id_seq'::regclass) not null
        constraint pk_documents_attachment_protocol
            primary key,
    protocol_id   integer                                                                   not null
        constraint fk_doc_attach_protocol_doc_protocol_protocol_id
            references documents.protocol
            on delete cascade,
    attachment_id integer                                                                   not null
        constraint fk_doc_attach_prot_doc_attach_attach_id
            references documents.attachment
            on delete cascade
);

alter table documents.attachment_protocol
    owner to postgres;

create index attachment_protocol_ix_attachment_id
    on documents.attachment_protocol (attachment_id);

create index attachment_protocol_ix_protocol_id
    on documents.attachment_protocol (protocol_id);

