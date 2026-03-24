create table contragent.reserve
(
    id                    integer default nextval('contragent.reserve_id_seq'::regclass) not null
        constraint pk_reserve
            primary key,
    contragent_account_id integer                                                        not null
        constraint fk_reserve_account
            references contragent.account
            on delete cascade,
    type_id               smallint                                                       not null
        constraint fk_reserve_reserve_type
            references contragent.reserve_type,
    date_begin            date                                                           not null,
    date_end              date
);

alter table contragent.reserve
    owner to postgres;

