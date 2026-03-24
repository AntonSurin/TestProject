create table law.docs
(
    id                 integer default nextval('law.docs_id_seq'::regclass) not null
        constraint pk_docs
            primary key,
    parent_id          integer,
    folder_id          integer                                              not null
        constraint fk_docs_folder
            references law.folder
            on delete cascade,
    date               date                                                 not null,
    payment_date       date,
    date_status_change date,
    sum                numeric(20, 2),
    status_id          integer
        constraint fk_docs_status
            references law.status,
    notifyed_id        integer,
    period_id          integer                                              not null,
    delivery_status    integer,
    judge_id           integer
        constraint fk_judge
            references law.judge
);

alter table law.docs
    owner to postgres;

create index docs_idx_folder_notify
    on law.docs (folder_id, notifyed_id) include (status_id);

