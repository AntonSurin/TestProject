create table adress.post
(
    id    integer default nextval('adress.post_id_seq'::regclass) not null
        constraint pk_post
            primary key,
    name  varchar(50)                                             not null,
    index varchar(6)                                              not null
);

alter table adress.post
    owner to postgres;

