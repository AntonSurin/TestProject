create table bank.list
(
    id                           integer default nextval('bank.list_id_seq'::regclass) not null
        constraint pk_list_8
            primary key,
    name                         varchar(500)                                          not null,
    old_import                   text,
    export                       text,
    is_use_bank_percent          boolean default false                                 not null,
    is_group_one_file            boolean default false                                 not null,
    export_procedure_name        varchar(50),
    export_procedure_header_name varchar(50),
    ftp_options                  varchar(4000),
    account_fine                 boolean default false                                 not null,
    import                       text,
    is_paying_agent              boolean default false                                 not null,
    bank_type                    smallint
);

alter table bank.list
    owner to postgres;

