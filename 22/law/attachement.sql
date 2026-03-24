create table law.attachement
(
    id   integer default nextval('law.attachement_id_seq'::regclass) not null
        constraint pk_attachement
            primary key,
    name varchar(100)                                                not null
);

alter table law.attachement
    owner to postgres;

