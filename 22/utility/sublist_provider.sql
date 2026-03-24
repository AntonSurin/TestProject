create table utility.sublist_provider
(
    id           integer default nextval('utility.sublist_provider_id_seq'::regclass) not null
        constraint pk_sub_list_provider
            primary key,
    sublist_id   integer                                                              not null
        constraint fk_sub_list_provider_list_sub_list
            references utility.sublist
            on update cascade,
    provider_id  integer                                                              not null
        constraint fk_sub_list_provider_list_provider
            references utility.provider
            on update cascade,
    territory_id integer                                                              not null
        constraint fk_sub_list_provider_territory
            references adress.territory
            on update cascade,
    house_id     integer                                                              not null
        constraint fk_sub_list_provider_house
            references adress.house
            on update cascade,
    date_begin   date                                                                 not null,
    date_end     date
);

alter table utility.sublist_provider
    owner to postgres;

create index sublist_provider_ix_sub_list_provider_date_end
    on utility.sublist_provider (date_end);

create index sublist_provider_ix_sub_list_provider_house_id
    on utility.sublist_provider (house_id) include (sublist_id, date_begin, date_end);

create index sublist_provider_ix_sub_list_provider_provider_id
    on utility.sublist_provider (provider_id);

create index sublist_provider_ix_sub_list_provider_sub_list_id
    on utility.sublist_provider (sublist_id);

create index sublist_provider_ix_sub_list_provider_territory_id
    on utility.sublist_provider (territory_id);

