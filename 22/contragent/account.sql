create table contragent.account
(
    id                integer default nextval('contragent.account_id_seq'::regclass) not null
        constraint pk_account_4
            primary key,
    contragent_id     integer                                                        not null
        constraint fk_account_list
            references contragent.list
            on delete cascade,
    account_id        integer                                                        not null
        constraint fk_account_account
            references adress.account
            on delete cascade,
    is_responsible    boolean                                                        not null,
    reg_date_begin    date,
    reg_date_end      date,
    is_reserved       boolean                                                        not null,
    reserver_date_end date,
    description       varchar(200)
);

alter table contragent.account
    owner to postgres;

create index account_idx_contragent_account_resp
    on contragent.account (account_id, is_responsible, contragent_id) include (reg_date_begin, reg_date_end, is_reserved, reserver_date_end);

create index account_idx_is_responsible
    on contragent.account (is_responsible) include (id, contragent_id, account_id);

create unique index account_ix_conragent_account
    on contragent.account (contragent_id, account_id);

