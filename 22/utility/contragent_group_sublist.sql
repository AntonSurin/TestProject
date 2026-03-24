create table utility.contragent_group_sublist
(
    id                  integer default nextval('utility.contragent_group_sublist_id_seq'::regclass) not null
        constraint pk_contragent_group_sub_list
            primary key,
    sublist_provider_id integer,
    group_id            integer,
    sublist_id          integer,
    house_id            integer,
    date_begin          date,
    date_end            date
);

alter table utility.contragent_group_sublist
    owner to postgres;

create index contragent_group_sublist_idx_house_id
    on utility.contragent_group_sublist (sublist_id, house_id) include (group_id);

create index contragent_group_sublist_idx_util_cgs_house_id_gp_id
    on utility.contragent_group_sublist (house_id, group_id);

create index contragent_group_sublist_idx_util_cgs_sub_prov_id
    on utility.contragent_group_sublist (sublist_provider_id);

