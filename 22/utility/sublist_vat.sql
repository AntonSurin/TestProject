create table utility.sublist_vat
(
    id              integer default nextval('utility.sublist_vat_id_seq'::regclass) not null
        constraint pk_sublist_vat
            primary key,
    date            timestamp(6)                                                    not null,
    session_id      integer
        constraint fk_sublist_vat_session
            references security.session,
    sublist_id      integer                                                         not null
        constraint fk_sublist_vat_sublist
            references utility.sublist,
    is_vat_applies  boolean                                                         not null,
    start_period_id integer                                                         not null
        constraint fk_sublist_vat_list
            references period.list,
    end_period_id   integer
        constraint fk_sublist_vat_list1
            references period.list
);

alter table utility.sublist_vat
    owner to postgres;

create unique index sublist_vat_ix_sublist_vat
    on utility.sublist_vat (sublist_id, start_period_id);

