create table gis.voting_protocol
(
    id         integer default nextval('gis.voting_protocol_id_seq'::regclass) not null
        constraint pk_voting_protocol
            primary key,
    guid       uuid                                                            not null,
    num        varchar(30)                                                     not null,
    date       timestamp(3)                                                    not null,
    status_gis varchar(10)                                                     not null
);

alter table gis.voting_protocol
    owner to postgres;

