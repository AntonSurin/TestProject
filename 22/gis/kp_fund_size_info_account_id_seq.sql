create sequence gis.kp_fund_size_info_account_id_seq;

alter sequence gis.kp_fund_size_info_account_id_seq owner to postgres;

alter sequence gis.kp_fund_size_info_account_id_seq owned by gis.kp_fund_size_info_account.id;

