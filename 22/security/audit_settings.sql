create table security.audit_settings
(
    id          integer      default nextval('security.audit_settings_id_seq'::regclass) not null
        constraint pk__audit_set__3214ec07c6dd2fd3
            primary key,
    modified_at timestamp(6) default now()                                               not null,
    session_id  integer                                                                  not null
        constraint fk_audit_settings_to_session
            references security.session,
    key         varchar(50)                                                              not null,
    old_value   varchar(100),
    new_value   varchar(100)
);

alter table security.audit_settings
    owner to postgres;

