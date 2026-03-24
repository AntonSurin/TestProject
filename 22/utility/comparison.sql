create table utility.comparison
(
    id             integer default nextval('utility.comparison_id_seq'::regclass) not null
        constraint pk_comparison
            primary key,
    odn_sublist_id integer                                                        not null
        constraint fk_comparison_sub_list
            references utility.sublist
            on delete cascade,
    sublist_id     integer                                                        not null
);

alter table utility.comparison
    owner to postgres;

