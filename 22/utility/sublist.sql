create table utility.sublist
(
    id           integer  default nextval('utility.sublist_id_seq'::regclass) not null
        constraint pk_sub_list
            primary key,
    parent_id    integer
        constraint fk_sublist_sublist
            references utility.sublist,
    list_id      integer                                                      not null
        constraint fk_sub_list_list
            references utility.list
            on update cascade on delete cascade,
    gis_guid     uuid,
    code         varchar(20),
    guid         uuid,
    name         varchar(100)                                                 not null,
    short_name   varchar(20)                                                  not null,
    date_begin   date                                                         not null,
    date_end     date,
    is_counter   boolean  default false                                       not null,
    unit_id      integer
        constraint fk_sub_list_unit
            references utility.unit
            on update cascade,
    is_odn       boolean  default false                                       not null,
    number       integer,
    type         smallint default 0                                           not null,
    is_day       boolean  default false                                       not null,
    is_kp        boolean,
    service_guid uuid     default gen_random_uuid()                           not null,
    gis_type     smallint,
    vat_type     integer,
    agent_type   smallint default 0                                           not null
);

alter table utility.sublist
    owner to postgres;

create unique index sublist_ix_short_name
    on utility.sublist (short_name);

create index sublist_ix_sub_list_list_id
    on utility.sublist (list_id);

create index sublist_ix_sub_list_unit_id
    on utility.sublist (unit_id);

create index sublist_ix_type
    on utility.sublist (type) include (name, unit_id, number);

create index sublist_non_clustered_index_20150603_121746
    on utility.sublist (short_name) include (is_counter, is_odn, type);

