create table counter.list
(
    id                               integer       default nextval('counter.list_id_seq'::regclass) not null
        constraint pk_list_2
            primary key,
    date_begin                       date                                                           not null,
    date_end                         date,
    sublist_id                       integer                                                        not null
        constraint fk_list_sub_list
            references utility.sublist
            on update cascade on delete cascade,
    active                           boolean       default true                                     not null,
    number                           smallint      default 1                                        not null,
    rate                             numeric(9, 6) default 1                                        not null,
    unit_id                          integer
        constraint fk_counter_unit
            references utility.unit,
    serial_number                    varchar(50),
    installation_date                date,
    verification_date                date,
    stamp_number                     varchar(50),
    antimagnet_stamp_number          varchar(50),
    verification_interval            integer,
    close_description_id             integer
        constraint fk_list_book1
            references gis.book,
    mark_id                          integer
        constraint fk_list_mark
            references counter.mark,
    model                            varchar(50),
    is_show_value                    smallint      default 1                                        not null,
    counter_type                     smallint      default 0                                        not null,
    factory_seal_date                date,
    temperature_sensor               boolean,
    pressure_sensor                  boolean,
    remote_metering_mode             boolean,
    temperature_sensing_element_info varchar(2000),
    pressure_sensing_element_info    varchar(2000),
    remote_metering_info_id          integer
        constraint fk_list_remote_metering_info
            references counter.remote_metering_info,
    version_guid                     uuid,
    root_guid                        uuid,
    unique_number                    varchar(15),
    service_guid                     uuid          default gen_random_uuid()                        not null,
    is_export_to_gis                 boolean       default true                                     not null,
    is_calculation                   boolean       default true                                     not null,
    failure_date                     date,
    last_arshin_api_sync_date        timestamp(6),
    is_consumed_volume               boolean
);

alter table counter.list
    owner to postgres;

create index list_idx_date_end
    on counter.list (date_end desc, is_show_value asc) include (rate, sublist_id, number, unit_id);

create index list_idx_is_show_value
    on counter.list (is_show_value) include (id, date_end, sublist_id, number, rate, unit_id);

create index list_idx_sublist_active
    on counter.list (sublist_id, active, is_calculation);

create index list_idx_verification
    on counter.list (date_end desc, active asc, verification_date desc, verification_interval asc);

