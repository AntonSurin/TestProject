create table documents.charter_detail
(
    id                 integer default nextval('documents.charter_detail_id_seq'::regclass) not null
        constraint pk_documents_charter_detail
            primary key,
    charter_id         integer                                                              not null
        constraint fk_doc_chart_detail_doc_chart_chart_id
            references documents.charter
            on delete cascade,
    detail_object      integer                                                              not null,
    from_day           integer,
    from_is_next_month boolean,
    to_day             integer                                                              not null,
    to_is_next_month   boolean                                                              not null
);

alter table documents.charter_detail
    owner to postgres;

