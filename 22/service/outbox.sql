create table service.outbox
(
    id            integer default nextval('service.outbox_id_seq'::regclass) not null
        constraint pk__outbox__3214ec07dafaebe6
            primary key,
    event_name    varchar(50)                                                not null,
    payload       text                                                       not null,
    create_date   timestamp(6)                                               not null,
    publish_date  timestamp(6),
    status        smallint                                                   not null,
    error_message text
);

alter table service.outbox
    owner to postgres;

