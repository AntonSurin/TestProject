create table documents.attachment
(
    id              integer default nextval('documents.attachment_id_seq'::regclass) not null
        constraint pk_documents_attachment
            primary key,
    file_base64     bytea,
    attachment_guid uuid,
    gost_hash       text,
    file_name       varchar(260)
);

alter table documents.attachment
    owner to postgres;

