create table bank.counting
(
    id          integer default nextval('bank.counting_id_seq'::regclass) not null
        constraint pk_counting_1
            primary key,
    bank_id     integer
        constraint fk_counting_list
            references bank.list
            on update cascade on delete cascade,
    group_id    integer
        constraint fk_counting_contragent_group
            references utility.contragent_group
            on delete cascade,
    counting_id integer
        constraint fk_counting_counting1
            references organization.counting
            on delete cascade,
    code        varchar(20),
    code_fine   varchar(20)
);

alter table bank.counting
    owner to postgres;

