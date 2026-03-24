create table gis.comments
(
    id            integer default nextval('gis.comments_id_seq'::regclass) not null
        constraint pk_comments
            primary key,
    key_id        integer                                                  not null,
    type_comments integer                                                  not null,
    comments      varchar(200)                                             not null
);

alter table gis.comments
    owner to postgres;

