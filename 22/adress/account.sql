create table adress.account
(
    id            integer default nextval('adress.account_id_seq'::regclass) not null
        constraint pk_client_account
            primary key,
    flat_id       integer                                                    not null
        constraint fk_client_account_apartment
            references adress.flat
            on update cascade on delete cascade,
    name          varchar(12)                                                not null,
    password_site integer,
    old_name      varchar(20),
    gis_name      uuid,
    order_id      smallint,
    parent_id     integer,
    group_id      smallint,
    house_id      integer                                                    not null
);

alter table adress.account
    owner to postgres;

create index account_idx_parent_house
    on adress.account (parent_id, house_id) include (id, flat_id, order_id, name, group_id);

create index account_ix_account_id_apart
    on adress.account (flat_id) include (name, password_site);

create index account_ix_adress_account_house_id
    on adress.account (house_id);

create unique index account_ix_name
    on adress.account (name, parent_id, group_id) include (flat_id, house_id);

