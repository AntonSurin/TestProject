create table contragent.contract
(
    id            integer default nextval('contragent.contract_id_seq'::regclass) not null
        constraint pk_contract_4
            primary key,
    contragent_id integer                                                         not null
        constraint fk_contract_list
            references contragent.list
            on delete cascade,
    kind_id       integer,
    number        varchar(100)                                                    not null,
    date_begin    date                                                            not null,
    date_end      date,
    type          varchar(100)
);

alter table contragent.contract
    owner to postgres;

