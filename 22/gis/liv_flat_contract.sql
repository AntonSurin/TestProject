create table gis.liv_flat_contract
(
    id                 integer default nextval('gis.liv_flat_contract_id_seq'::regclass) not null
        constraint pk_liv_flat_contract
            primary key,
    contract_id        integer                                                           not null
        constraint fk_liv_flat_contract_contract_data
            references gis.contract_data,
    payment_guid       uuid                                                              not null,
    object_guid        uuid,
    begin_date         timestamp(3)                                                      not null,
    end_date           timestamp(3)                                                      not null,
    payment_size       numeric(10, 2)                                                    not null,
    status_gis         integer                                                           not null,
    is_protocol        boolean,
    voting_protocol_id integer
        constraint fk_liv_flat_contract_voting_protocol
            references gis.voting_protocol
);

alter table gis.liv_flat_contract
    owner to postgres;

