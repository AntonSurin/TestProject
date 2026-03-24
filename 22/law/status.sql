create table law.status
(
    id   integer default nextval('law.status_id_seq'::regclass) not null
        constraint pk_status
            primary key,
    name varchar(50)                                            not null
);

alter table law.status
    owner to postgres;

