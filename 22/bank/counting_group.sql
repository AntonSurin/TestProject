create table bank.counting_group
(
    id          integer default nextval('bank.counting_group_id_seq'::regclass) not null
        constraint pk_counting_group
            primary key,
    bank_id     integer
        constraint fk_counting_group_list
            references bank.list
            on update cascade on delete cascade,
    group_id    integer
        constraint fk_counting_group_contragent_group
            references utility.contragent_group
            on delete cascade,
    counting_id integer
        constraint fk_counting_group_contragent_counting
            references contragent.counting
            on delete cascade,
    code        varchar(20),
    code_fine   varchar(20)
);

alter table bank.counting_group
    owner to postgres;

