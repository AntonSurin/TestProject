create table gis.kp_fund_size_info_house
(
    id                          integer default nextval('gis.kp_fund_size_info_house_id_seq'::regclass) not null
        constraint pk_kp_fund_size_info_house
            primary key,
    house_id                    integer                                                                 not null,
    period_gis                  varchar(150),
    start_period                timestamp(3)                                                            not null,
    end_period                  timestamp(3)                                                            not null,
    fund_size_info_guid         uuid,
    status                      integer                                                                 not null,
    start_balance               numeric(13, 2)                                                          not null,
    end_balance                 numeric(13, 2)                                                          not null,
    sent_on_capital_repair      numeric(13, 2)                                                          not null,
    debt_for_performed_work     numeric(13, 2)                                                          not null,
    start_balance_gis           numeric(13, 2),
    end_balance_gis             numeric(13, 2),
    sent_on_capital_repair_gis  numeric(13, 2),
    debt_for_performed_work_gis numeric(13, 2)
);

alter table gis.kp_fund_size_info_house
    owner to postgres;

