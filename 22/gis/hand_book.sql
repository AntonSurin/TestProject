create table gis.hand_book
(
    id                      integer default nextval('gis.hand_book_id_seq'::regclass) not null
        constraint pk_gis_hand_book
            primary key,
    is_actual               boolean                                                   not null,
    modified                timestamp(3)                                              not null,
    guid                    uuid                                                      not null,
    parent_guid             uuid,
    registry_number         integer                                                   not null,
    code                    varchar(20),
    name                    varchar(255),
    value                   varchar(4000),
    type_name               varchar(50),
    organization_setting_id integer
);

alter table gis.hand_book
    owner to postgres;

create index hand_book_idx_name
    on gis.hand_book (name, registry_number, type_name) include (guid, parent_guid, code, value);

