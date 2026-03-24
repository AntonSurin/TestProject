create table parametr.sublist
(
    sublist_id  integer not null
        constraint fk_prametr_sublist
            references utility.sublist
            on update cascade,
    parametr_id integer not null,
    catalog_id  integer not null,
    constraint pk__sublist__8d16c095f2bd82c7
        primary key (sublist_id, catalog_id)
);

alter table parametr.sublist
    owner to postgres;

create index sublist_idx_paramertr_id
    on parametr.sublist (sublist_id);

