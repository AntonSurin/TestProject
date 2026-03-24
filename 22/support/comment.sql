create table support.comment
(
    id               uuid         not null
        constraint pk_comment_1
            primary key,
    task_id          uuid         not null
        constraint fk_comment_task
            references support.task,
    created_date     timestamp(6) not null,
    is_suport_user   boolean,
    commentator_name varchar(50),
    text             text,
    last_update_date timestamp(6),
    attachments      text         not null,
    created_utc_date timestamp(6)
);

alter table support.comment
    owner to postgres;

