create table house.contract
(
    id        integer default nextval('house.contract_id_seq'::regclass) not null
        constraint pk_contract
            primary key,
    house_id  integer                                                    not null,
    report_id integer                                                    not null
        constraint fk_contract_contract_list
            references report.contract_list
);

alter table house.contract
    owner to postgres;

