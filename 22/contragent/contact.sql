create table contragent.contact
(
    contragent_id integer not null
        constraint pk_contact
            primary key
        constraint fk_contact_list
            references contragent.list
            on delete cascade,
    phone         varchar(1000),
    email         varchar(100)
);

alter table contragent.contact
    owner to postgres;

