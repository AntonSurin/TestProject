create table gis.voting_protocol_house
(
    id          integer default nextval('gis.voting_protocol_house_id_seq'::regclass) not null
        constraint pk_voting_protocol_house
            primary key,
    protocol_id integer                                                               not null
        constraint fk_voting_protocol_house_voting_protocol
            references gis.voting_protocol,
    fias        uuid                                                                  not null,
    house_id    integer                                                               not null
);

alter table gis.voting_protocol_house
    owner to postgres;

