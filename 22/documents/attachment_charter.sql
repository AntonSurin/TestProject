create table documents.attachment_charter
(
    id            integer default nextval('documents.attachment_charter_id_seq'::regclass) not null
        constraint pk_documents_attachment_charter
            primary key,
    charter_id    integer                                                                  not null
        constraint fk_doc_attach_chart_doc_chart_chart_id
            references documents.charter
            on delete cascade,
    attachment_id integer                                                                  not null
        constraint fk_doc_attach_chart_doc_attach_attach_id
            references documents.attachment
            on delete cascade
);

alter table documents.attachment_charter
    owner to postgres;

