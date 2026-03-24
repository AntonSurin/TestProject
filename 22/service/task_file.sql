create table service.task_file
(
    id           integer default nextval('service.task_file_id_seq'::regclass) not null
        constraint pk_task_file
            primary key,
    task_id      integer                                                       not null
        constraint fk_task_file_task
            references service.task
            on delete cascade,
    service_guid varchar(50),
    name         varchar(100)                                                  not null
);

alter table service.task_file
    owner to postgres;

