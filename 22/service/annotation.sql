create table service.annotation
(
    id           integer default nextval('service.annotation_id_seq'::regclass) not null
        constraint pk_database_annotation
            primary key,
    task_number  integer                                                        not null,
    comment      text                                                           not null,
    created_date timestamp(3)                                                   not null,
    username     varchar(50)                                                    not null
);

alter table service.annotation
    owner to postgres;

