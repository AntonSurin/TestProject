create table documents.charter
(
    id           integer default nextval('documents.charter_id_seq'::regclass) not null
        constraint pk_charter_charter
            primary key,
    guid         uuid,
    date_begin   timestamp(3)                                                  not null,
    date_end     timestamp(3),
    reason       varchar(250),
    status       varchar(20),
    version_guid uuid
);

alter table documents.charter
    owner to postgres;

