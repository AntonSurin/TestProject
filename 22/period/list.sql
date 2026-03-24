create table period.list
(
    id           integer default nextval('period.list_id_seq'::regclass) not null
        constraint pk_list
            primary key,
    month_id     smallint                                                not null,
    name_month   varchar(8)                                              not null,
    year         integer                                                 not null,
    date_begin   date                                                    not null,
    date_end     date                                                    not null,
    day_in_month smallint                                                not null,
    is_active    boolean                                                 not null,
    is_working   boolean                                                 not null,
    is_open      boolean                                                 not null,
    date_open    timestamp(3),
    is_visible   boolean default true                                    not null
);

alter table period.list
    owner to postgres;

create index list_idx_active
    on period.list (is_active);

create index list_non_clustered_index_20150428_195250
    on period.list (is_working) include (date_begin, date_end);

create index list_non_clustered_index_20150428_195327
    on period.list (id) include (date_begin, date_end);

