create table portal.upload
(
    id           integer default nextval('portal.upload_id_seq'::regclass) not null
        constraint pk_upload_1
            primary key,
    event_name   varchar(50)                                               not null,
    data         text                                                      not null,
    is_processed boolean default false                                     not null,
    stack_trace  text
);

alter table portal.upload
    owner to postgres;

