create table service.task
(
    id                       integer default nextval('service.task_id_seq'::regclass) not null
        constraint pk_task
            primary key,
    service_guid             varchar(50)                                              not null,
    parent_service_guid      varchar(50),
    title                    varchar(150)                                             not null,
    responsible_name         varchar(50),
    responsible_surname      varchar(50),
    description              text                                                     not null,
    date                     timestamp(3)                                             not null,
    status                   varchar(50),
    date_begin               timestamp(6),
    date_end                 timestamp(6),
    responsible_service_guid varchar(50),
    number                   varchar(20),
    service_category_guid    varchar(50),
    user_name                varchar(50),
    phone                    varchar(50),
    rating                   smallint,
    date_rating              timestamp(3),
    signature_id             smallint,
    favorites                boolean default false                                    not null
);

alter table service.task
    owner to postgres;

create unique index task_ac_service_guid
    on service.task (service_guid);

