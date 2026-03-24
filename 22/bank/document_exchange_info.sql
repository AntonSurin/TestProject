create table bank.document_exchange_info
(
    id                    integer default nextval('bank.document_exchange_info_id_seq'::regclass) not null
        constraint pk_bank_document_exchange_info
            primary key,
    session_id            integer                                                                 not null
        constraint fk_bank_document_exchange_info_session
            references security.session,
    created_at            timestamp(6)                                                            not null,
    file_name             varchar(200)                                                            not null,
    document_start_date   timestamp(6)                                                            not null,
    document_end_date     timestamp(6)                                                            not null,
    document_created_date timestamp(6)                                                            not null,
    countings             varchar(200)                                                            not null
);

alter table bank.document_exchange_info
    owner to postgres;

