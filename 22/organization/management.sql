create table organization.management
(
    organization_id integer  not null
        constraint fk_organization
            references organization.list,
    contragent_id   integer  not null
        constraint fk_contragent
            references contragent.list,
    member_ship     smallint not null,
    date_begin      date     not null,
    date_end        date     not null,
    constraint pk_organization_contragent
        primary key (organization_id, contragent_id)
);

alter table organization.management
    owner to postgres;

