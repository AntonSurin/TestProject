create table organization.cashbox
(
    id              integer default nextval('organization.cashbox_id_seq'::regclass) not null
        constraint pk_cashbox
            primary key,
    organization_id integer                                                          not null
        constraint fk_cashbox_list
            references organization.list
            on delete cascade,
    tax_type        smallint,
    reg_number      varchar(50),
    date            date,
    block_date      date
);

alter table organization.cashbox
    owner to postgres;

