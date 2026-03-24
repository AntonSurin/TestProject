create table security.audit_settings_description
(
    id                integer default nextval('security.audit_settings_description_id_seq'::regclass) not null
        constraint pk__audit_set__3214ec070a08fe37
            primary key,
    audit_settings_id integer                                                                         not null
        constraint fk_audit_settings_description_audit_settings
            references security.audit_settings,
    description       varchar(200)                                                                    not null
);

alter table security.audit_settings_description
    owner to postgres;

