create table documents.contract_detail
(
    id                 integer default nextval('documents.contract_detail_id_seq'::regclass) not null
        constraint pk_documents_contract_detail
            primary key,
    contract_id        integer                                                               not null
        constraint fk_doc_contr_detail_doc_contr_contr_id
            references documents.contract
            on delete cascade,
    detail_object      integer                                                               not null,
    from_day           integer,
    from_is_next_month boolean,
    to_day             integer                                                               not null,
    to_is_next_month   boolean                                                               not null
);

alter table documents.contract_detail
    owner to postgres;

