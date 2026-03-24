create table utility.type
(
    id         smallint default nextval('utility.type_id_seq'::regclass) not null
        constraint pk_type_3
            primary key
        constraint fk_type_type1
            references utility.type,
    parent_id  smallint
        constraint fk_type_type
            references utility.type,
    name       varchar(100),
    is_visible boolean  default true                                     not null,
    is_summary boolean  default false                                    not null,
    order_id   smallint
);

alter table utility.type
    owner to postgres;

create index type_idx_parent_id
    on utility.type (parent_id) include (name, is_visible, is_summary);

