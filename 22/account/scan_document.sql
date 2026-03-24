create table account.scan_document
(
    id            integer default nextval('account.scan_document_id_seq'::regclass) not null
        constraint pk_scan_document
            primary key,
    account_id    integer                                                           not null
        constraint fk_scan_document_account
            references adress.account
            on delete cascade,
    display_name  varchar(50)                                                       not null,
    date_uploaded date                                                              not null,
    comment       varchar(100),
    file_path     varchar(255)                                                      not null,
    archive       boolean,
    file_size     numeric(9, 5),
    delete_date   date
);

alter table account.scan_document
    owner to postgres;

