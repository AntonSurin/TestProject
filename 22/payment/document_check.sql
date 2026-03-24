create table payment.document_check
(
    id             integer  default nextval('payment.document_check_id_seq'::regclass) not null
        constraint pk_document_check
            primary key,
    service_guid   uuid                                                                not null,
    status         smallint default 0                                                  not null,
    upload_number  integer
        constraint fk_payment_document_check_upload_number
            references payment.upload_info,
    is_first       boolean  default false                                              not null,
    is_print_check boolean  default false                                              not null,
    check_type     smallint default 0                                                  not null,
    ignored        boolean  default false                                              not null,
    account_id     integer                                                             not null
);

alter table payment.document_check
    owner to postgres;

create index document_check_payment_document_check_account_id
    on payment.document_check (account_id);

create index document_check_payment_document_check_status_is_first
    on payment.document_check (status, is_first) include (id, service_guid, upload_number, is_print_check, check_type);

