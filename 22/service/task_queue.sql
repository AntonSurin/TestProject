create table service.task_queue
(
    id            integer default nextval('service.task_queue_id_seq'::regclass) not null,
    object_id     integer                                                        not null,
    date          timestamp(3)                                                   not null,
    status        smallint                                                       not null,
    type          smallint                                                       not null,
    text          varchar(255)                                                   not null,
    error_message text,
    user_hash     uuid                                                           not null
);

alter table service.task_queue
    owner to postgres;

