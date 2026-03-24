create table security.role_rule
(
    id        integer default nextval('security.role_rule_id_seq'::regclass) not null
        constraint pk_role_rule
            primary key,
    role_id   integer                                                        not null
        constraint fk_role_rule_role
            references security.role
            on delete cascade,
    rule_id   integer                                                        not null
        constraint fk_role_rule_rule
            references security.rule
            on delete cascade,
    has_right boolean default true                                           not null
);

alter table security.role_rule
    owner to postgres;

