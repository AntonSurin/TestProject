create table counter.mark
(
    id   integer default nextval('counter.mark_id_seq'::regclass) not null
        constraint pk_mark
            primary key,
    name varchar(50)
);

alter table counter.mark
    owner to postgres;

