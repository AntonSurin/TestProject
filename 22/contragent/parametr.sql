create table contragent.parametr
(
    id                    integer default nextval('contragent.parametr_id_seq'::regclass) not null
        constraint pk_parametr_1
            primary key,
    contragent_account_id integer                                                         not null
        constraint fk_parametr_account
            references contragent.account
            on delete cascade,
    parametr_id           integer
        constraint fk_parametr_list
            references parametr.list,
    book_id               integer
);

alter table contragent.parametr
    owner to postgres;

create unique index parametr_idx_contragent_parametr
    on contragent.parametr (contragent_account_id, parametr_id) include (book_id);

create index parametr_idx_parametr
    on contragent.parametr (parametr_id) include (contragent_account_id, book_id);

