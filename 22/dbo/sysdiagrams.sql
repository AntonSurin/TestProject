create table dbo.sysdiagrams
(
    name         varchar(128)                                                        not null,
    principal_id integer                                                             not null,
    diagram_id   integer default nextval('dbo.sysdiagrams_diagram_id_seq'::regclass) not null
        constraint pk__sysdiagr__c2b05b6112bbd5b6
            primary key,
    version      integer,
    definition   bytea
);

alter table dbo.sysdiagrams
    owner to postgres;

create unique index sysdiagrams_uk_principal_name
    on dbo.sysdiagrams (principal_id, name);

