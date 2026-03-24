create sequence security.rule_id_seq;

alter sequence security.rule_id_seq owner to postgres;

alter sequence security.rule_id_seq owned by security.rule.id;

