create table domyland.sublist
(
    id          integer default nextval('domyland.sublist_id_seq'::regclass) not null
        constraint pk_sub_list_2
            primary key,
    counting_id integer,
    sublist_id  integer                                                      not null,
    tarif       numeric(10, 2)                                               not null,
    domyland_id uuid                                                         not null,
    status      boolean                                                      not null,
    is_kp       boolean                                                      not null
);

alter table domyland.sublist
    owner to postgres;

create unique index sublist_ix_domyland_sublist_countind_sublist_tarif_is_kp
    on domyland.sublist (counting_id, sublist_id, tarif, is_kp);

