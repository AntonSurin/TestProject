create table payment.group_detal
(
    id         integer default nextval('payment.group_detal_id_seq'::regclass) not null
        constraint pk_split_by_group_result
            primary key,
    payment_id integer                                                         not null
        constraint fk_split_by_group_result_list
            references payment.list
            on delete cascade,
    group_id   integer                                                         not null
        constraint fk_split_by_group_result_contragent_group
            references utility.contragent_group,
    sum        numeric(15, 2)                                                  not null
);

alter table payment.group_detal
    owner to postgres;

create unique index group_detal_idx_unique_payment_group_detal
    on payment.group_detal (payment_id, group_id);

