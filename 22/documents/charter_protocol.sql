create table documents.charter_protocol
(
    id              integer default nextval('documents.charter_protocol_id_seq'::regclass) not null
        constraint pk_documents_charter_protocol
            primary key,
    charter_id      integer                                                                not null
        constraint fk_doc_chart_protocol_doc_chart_chart_id
            references documents.charter
            on delete cascade,
    protocol_type   integer                                                                not null,
    purchase_number varchar(255),
    name            varchar(100),
    description     varchar(500)
);

alter table documents.charter_protocol
    owner to postgres;

