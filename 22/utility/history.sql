create table utility.history
(
    period_id    integer not null,
    type_id      integer not null,
    parent_id    integer,
    type_name    varchar(150),
    is_visible   boolean,
    is_summary   boolean,
    order_id     smallint,
    sublist_id   integer not null,
    list_id      integer,
    gis_guid     uuid,
    code         varchar(20),
    guid         uuid,
    name         varchar(150),
    short_name   varchar(20),
    date_begin   date,
    date_end     date,
    is_counter   boolean,
    unit_id      integer,
    is_odn       boolean,
    number       integer,
    type         smallint,
    is_day       boolean,
    is_kp        boolean,
    service_guid uuid,
    is_on        boolean,
    gis_type     smallint,
    vat_type     smallint,
    constraint pk_result
        primary key (period_id, type_id, sublist_id)
);

alter table utility.history
    owner to postgres;

