create table counter.counters_in_group
(
    id                integer default nextval('counter.counters_in_group_id_seq'::regclass) not null
        constraint pk_counters_in_group
            primary key,
    group_id          integer                                                               not null
        constraint fk_counters_in_group_group
            references counter."group"
            on update cascade on delete cascade,
    parent_counter_id integer                                                               not null,
    child_counter_id  integer                                                               not null,
    sublist_id        integer
        constraint fk_counters_in_group_sub_list
            references utility.sublist
            on update cascade on delete cascade
);

alter table counter.counters_in_group
    owner to postgres;

