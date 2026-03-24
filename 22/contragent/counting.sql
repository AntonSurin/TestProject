create table contragent.counting
(
    id             integer default nextval('contragent.counting_id_seq'::regclass) not null
        constraint pk_counting_3
            primary key,
    contragent_id  integer                                                         not null
        constraint fk_counting_list
            references contragent.list
            on delete cascade,
    name           varchar(200)                                                    not null,
    bik            varchar(9)                                                      not null,
    rs             varchar(20)                                                     not null,
    ks             varchar(20)                                                     not null,
    kbk            varchar(20),
    payment_reason varchar(100),
    bank_adress    varchar(300)                                                    not null,
    is_default     boolean default false                                           not null
);

alter table contragent.counting
    owner to postgres;

create index counting_idx_contragent
    on contragent.counting (contragent_id, is_default) include (bik, rs, ks, bank_adress);

