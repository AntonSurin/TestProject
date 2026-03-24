create table special.version
(
    id      integer      default nextval('special.version_id_seq'::regclass) not null
        constraint pk_version
            primary key,
    version integer,
    date    timestamp(3) default now()                                       not null
);

alter table special.version
    owner to postgres;

create unique index version_ix_special_version
    on special.version (version desc);

