create table documents.contract_sublist
(
    id           integer default nextval('documents.contract_sublist_id_seq'::regclass) not null
        constraint pk_contract_sublist_1
            primary key,
    contract_id  integer                                                                not null
        constraint fk_contract_sublist_contract1
            references documents.contract
            on delete cascade,
    sublist_guid uuid                                                                   not null,
    sublist_code varchar(50)                                                            not null,
    start_date   date                                                                   not null,
    end_date     date                                                                   not null,
    is_house     boolean                                                                not null
);

alter table documents.contract_sublist
    owner to postgres;

