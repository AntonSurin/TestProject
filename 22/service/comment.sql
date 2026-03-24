create table service.comment
(
    id                 integer default nextval('service.comment_id_seq'::regclass) not null
        constraint pk_comment
            primary key,
    task_id            integer
        constraint fk_comment_task
            references service.task
            on delete cascade,
    service_guid       varchar(50),
    author             varchar(50),
    message            text                                                        not null,
    is_support_message boolean                                                     not null,
    date               timestamp(6)
);

alter table service.comment
    owner to postgres;

