create table gis.kp_fund_size_info_account
(
    id                       integer default nextval('gis.kp_fund_size_info_account_id_seq'::regclass) not null
        constraint pk_kp_fund_size_info_account
            primary key,
    fund_size_info_id        integer                                                                   not null
        constraint fk_kp_fund_size_info_account_kp_fund_size_info_house
            references gis.kp_fund_size_info_house,
    account_id               integer,
    account_guid             uuid                                                                      not null,
    start_balance            numeric(18, 2)                                                            not null,
    end_balance              numeric(18, 2)                                                            not null,
    accrued_contribution     numeric(13, 2)                                                            not null,
    accrued_penalty          numeric(13, 2)                                                            not null,
    paid_contribution        numeric(13, 2)                                                            not null,
    paid_penalty             numeric(13, 2)                                                            not null,
    start_balance_gis        numeric(18, 2),
    end_balance_gis          numeric(18, 2),
    accrued_contribution_gis numeric(13, 2),
    accrued_penalty_gis      numeric(13, 2),
    paid_contribution_gis    numeric(13, 2),
    paid_penalty_gis         numeric(13, 2)
);

alter table gis.kp_fund_size_info_account
    owner to postgres;

