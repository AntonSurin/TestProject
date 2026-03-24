create table dbo.person_after_parses
(
    id               integer default nextval('dbo.person_after_parses_id_seq'::regclass) not null
        constraint pk_dbo_person_after_parses
            primary key,
    person_id        integer                                                             not null,
    account_id       integer                                                             not null,
    surname          text,
    name             text,
    middlename       text,
    left_after_parse text
);

alter table dbo.person_after_parses
    owner to postgres;

