create table law.notifyed
(
    id              integer default nextval('law.notifyed_id_seq'::regclass) not null
        constraint pk_notifyed
            primary key,
    folder_id       integer
        constraint fk_notifyed_folder
            references law.folder
            on delete cascade,
    date_notifyed   timestamp(3)                                             not null,
    date            timestamp(3)                                             not null,
    caption         varchar(100)                                             not null,
    comment         text                                                     not null,
    delivery_status integer default 3                                        not null
);

alter table law.notifyed
    owner to postgres;

