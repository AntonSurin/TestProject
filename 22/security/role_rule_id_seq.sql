create sequence security.role_rule_id_seq;

alter sequence security.role_rule_id_seq owner to postgres;

alter sequence security.role_rule_id_seq owned by security.role_rule.id;

