create table utility.contragent_group
(
    id                              integer default nextval('utility.contragent_group_id_seq'::regclass) not null
        constraint pk_contragent_group
            primary key,
    name                            varchar(100),
    contragent_id                   integer
        constraint fk_contragent_group_list
            references contragent.list,
    counting_id                     integer
        constraint fk_contragent_group_counting
            references contragent.counting,
    invoice_type                    integer,
    invoice_header                  varchar(50),
    qr_code                         varchar(500),
    anotation                       varchar(1000),
    worker_organization_id          integer,
    worker_organization_counting_id integer
);

alter table utility.contragent_group
    owner to postgres;

