create table adress.street
(
    id                  integer default nextval('adress.street_id_seq'::regclass) not null
        constraint pk_street
            primary key,
    street_book_id      integer                                                   not null
        constraint fk_street_sprav_street
            references adress.street_book
            on update cascade,
    settlement_id       integer                                                   not null
        constraint fk_street_settlement
            references adress.settlement,
    name                varchar(200)                                              not null,
    address_parser_guid uuid
);

alter table adress.street
    owner to postgres;

create index street_ix_street_settlement_id
    on adress.street (settlement_id);

create index street_ix_street_street_book_id
    on adress.street (street_book_id);

