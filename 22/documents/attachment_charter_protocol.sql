create table documents.attachment_charter_protocol
(
    id                  integer default nextval('documents.attachment_charter_protocol_id_seq'::regclass) not null
        constraint pk_documents_attachment_charter_protocol
            primary key,
    charter_protocol_id integer                                                                           not null
        constraint fk_doc_chart_protcl_chart_protcl_id
            references documents.charter_protocol
            on delete cascade,
    attachment_id       integer                                                                           not null
        constraint fk_doc_atach_chart_protcl_doc_atach_atach_id
            references documents.attachment
            on delete cascade
);

alter table documents.attachment_charter_protocol
    owner to postgres;

