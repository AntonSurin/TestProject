create table eco.contract_house
(
    id          integer default nextval('eco.contract_house_id_seq'::regclass) not null
        constraint pk_contract_house
            primary key,
    contract_id integer                                                        not null
        constraint fk_contract_house_contract
            references eco.contract
            on delete cascade,
    house_id    integer                                                        not null
);

alter table eco.contract_house
    owner to postgres;

