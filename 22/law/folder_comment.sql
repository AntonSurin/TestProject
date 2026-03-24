create table law.folder_comment
(
    id        integer default nextval('law.folder_comment_id_seq'::regclass) not null
        constraint pk_folder_comment
            primary key,
    folder_id integer                                                        not null
        constraint fk_comment_folder
            references law.folder
            on delete cascade,
    text      text                                                           not null
);

alter table law.folder_comment
    owner to postgres;

