create table domyland.messages
(
    id            integer default nextval('domyland.messages_id_seq'::regclass) not null
        constraint pk_messages
            primary key,
    type          integer                                                       not null,
    date_create   timestamp(3)                                                  not null,
    date_response timestamp(3),
    is_error      boolean,
    error_text    text,
    message_guid  uuid,
    task_log_id   varchar(50),
    status        boolean,
    object_id     integer,
    sub_info      varchar(50)
);

alter table domyland.messages
    owner to postgres;

