create table counter.remote_metering_info
(
    id   integer default nextval('counter.remote_metering_info_id_seq'::regclass) not null
        constraint pk_remote_metering_info
            primary key,
    name varchar(2000)
);

alter table counter.remote_metering_info
    owner to postgres;

