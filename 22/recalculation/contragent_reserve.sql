create table recalculation.contragent_reserve
(
    id                    integer default nextval('recalculation.contragent_reserve_id_seq'::regclass) not null
        constraint pk_contragent_reserve
            primary key,
    root_id               integer                                                                      not null
        constraint fk_contragent_reserve_root
            references recalculation.root
            on delete cascade,
    contragent_account_id integer                                                                      not null
        constraint fk_contragent_reserve_account
            references contragent.account,
    book_id               integer,
    type_id               smallint,
    date_begin            date                                                                         not null,
    date_end              date
);

alter table recalculation.contragent_reserve
    owner to postgres;

