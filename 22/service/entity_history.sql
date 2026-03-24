create table service.entity_history
(
    id             integer default nextval('service.entity_history_id_seq'::regclass) not null
        constraint pk_entity_history
            primary key,
    date           timestamp(6)                                                       not null,
    session_id     integer                                                            not null
        constraint fk_entity_history_session
            references security.session,
    entity_id      integer                                                            not null,
    entity_type    varchar(50)                                                        not null,
    operation_type smallint                                                           not null,
    property_name  varchar(100),
    property_value varchar(700)
);

alter table service.entity_history
    owner to postgres;

