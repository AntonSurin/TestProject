create table organization.chairman_history
(
    id              integer default nextval('organization.chairman_history_id_seq'::regclass) not null
        constraint pk__chairman__3214ec0714708af5
            primary key,
    organization_id integer                                                                   not null
        constraint fk_organization_chairman_history
            references organization.list,
    contragent_id   integer                                                                   not null
        constraint fk_contragent_chairman_history
            references contragent.list,
    title           smallint                                                                  not null,
    date_begin      date                                                                      not null,
    date_end        date                                                                      not null
);

alter table organization.chairman_history
    owner to postgres;

