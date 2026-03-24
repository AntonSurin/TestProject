create sequence security.audit_settings_id_seq;

alter sequence security.audit_settings_id_seq owner to postgres;

alter sequence security.audit_settings_id_seq owned by security.audit_settings.id;

