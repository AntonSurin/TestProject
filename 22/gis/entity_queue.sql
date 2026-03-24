create table gis.entity_queue
(
    id             integer default nextval('gis.entity_queue_id_seq'::regclass) not null
        constraint pk_entity_queue
            primary key,
    message_id     integer                                                      not null
        constraint fk_entity_queue_message
            references gis.message
            on update cascade on delete cascade,
    transport_guid uuid                                                         not null,
    entity_id      integer                                                      not null,
    type_name      varchar(50)                                                  not null,
    guid           uuid,
    unique_number  varchar(32),
    sub_info       text,
    error_text     text,
    error_code     varchar(11)
);

alter table gis.entity_queue
    owner to postgres;

create index entity_queue_index_message_id_type_name
    on gis.entity_queue (message_id, type_name) include (entity_id, guid, unique_number, error_text, error_code);

create index entity_queue_non_clustered_index_entity_id_type_name
    on gis.entity_queue (entity_id, type_name);

