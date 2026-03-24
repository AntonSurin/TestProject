create table support.task
(
    id               uuid          not null
        constraint pk_task_1
            primary key,
    parent_id        uuid,
    item_id          integer       not null,
    created_date     timestamp(3)  not null,
    date_begin       timestamp(3),
    date_end         timestamp(3),
    last_update_date timestamp(6),
    number           integer,
    applicant_name   varchar(50),
    applicant_phone  varchar(50),
    title            varchar(255)  not null,
    description      varchar(3000) not null,
    responsible      varchar(100),
    status           integer       not null,
    rating           smallint,
    date_rating      timestamp(3),
    favorites        boolean       not null,
    attachments      text
);

alter table support.task
    owner to postgres;

