create table contragent.owner_documents
(
    id                    integer default nextval('contragent.owner_documents_id_seq'::regclass) not null
        constraint pk_owner_documents
            primary key,
    contragent_account_id integer                                                                not null
        constraint fk_owner_documents_account
            references contragent.account
            on delete cascade,
    kind_id               integer,
    is_by_id              integer,
    series                varchar(100),
    number                varchar(100),
    share                 varchar(10),
    date_begin            date,
    date_end              date,
    is_common_owner       boolean default false                                                  not null
);

alter table contragent.owner_documents
    owner to postgres;

create index owner_documents_idx_conragent_date_end
    on contragent.owner_documents (contragent_account_id, date_begin, date_end) include (kind_id, is_by_id, series, number, share);

