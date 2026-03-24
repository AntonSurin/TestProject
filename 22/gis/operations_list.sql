create table gis.operations_list
(
    id                      integer default nextval('gis.operations_list_id_seq'::regclass) not null
        constraint pk_detail_operations
            primary key,
    name                    varchar(50),
    type                    varchar(50),
    date_create             timestamp(3)                                                    not null,
    date_begin              timestamp(3),
    date_end                timestamp(3),
    parent_id               integer
        constraint fk_operations_list_operations_list1
            references gis.operations_list,
    next_id                 integer
        constraint fk_operations_list_operations_list
            references gis.operations_list,
    status                  integer                                                         not null,
    error_text              text,
    path                    varchar(250),
    save_result             boolean,
    path_result             varchar(250),
    session_id              integer,
    parameters              text,
    organization_setting_id integer
);

alter table gis.operations_list
    owner to postgres;

create index operations_list_idx_next_id
    on gis.operations_list (next_id);

create index operations_list_idx_parent_id
    on gis.operations_list (parent_id);

