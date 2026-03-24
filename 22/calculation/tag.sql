create table calculation.tag
(
    id   integer default nextval('calculation.tag_id_seq'::regclass) not null
        constraint pk_tag
            primary key,
    name varchar(100)                                                not null
);

alter table calculation.tag
    owner to postgres;

