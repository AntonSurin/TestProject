create table organization.employee
(
    id                  integer default nextval('organization.employee_id_seq'::regclass) not null
        constraint pk_employee
            primary key,
    list_id             integer                                                           not null
        constraint fk_employee_list
            references organization.list,
    title_id            integer                                                           not null
        constraint fk_employee_title
            references organization.title,
    surname             varchar(150)                                                      not null,
    name                varchar(100),
    middlename          varchar(100),
    phone               varchar(16),
    type                smallint,
    is_confidant        boolean default false,
    genitive_surname    varchar(150),
    genitive_name       varchar(100),
    genitive_middlename varchar(100),
    inn                 varchar(12),
    is_archival         boolean default false                                             not null,
    full_name           varchar generated always as ((
        ((((surname)::text || ' '::text) || (COALESCE(name, ''::character varying))::text) || ' '::text) ||
        (COALESCE(middlename, ''::character varying))::text)) stored,
    genitive_full_name  varchar generated always as ((
        ((((genitive_surname)::text || ' '::text) || (COALESCE(genitive_name, ''::character varying))::text) ||
         ' '::text) || (COALESCE(genitive_middlename, ''::character varying))::text)) stored,
    genitive_short_name varchar generated always as (((((genitive_surname)::text || ' '::text) ||
                                                       CASE
                                                           WHEN (length((COALESCE(genitive_name, ''::character varying))::text) > 0)
                                                               THEN ("left"((genitive_name)::text, 1) || '.'::text)
                                                           ELSE ''::text
                                                           END) ||
                                                      CASE
                                                          WHEN (
                                                              length((COALESCE(genitive_middlename, ''::character varying))::text) >
                                                              0)
                                                              THEN ("left"((genitive_middlename)::text, 1) || '.'::text)
                                                          ELSE ''::text
                                                          END)) stored,
    short_name          varchar generated always as (((((surname)::text || ' '::text) ||
                                                       CASE
                                                           WHEN (length((COALESCE(name, ''::character varying))::text) > 0)
                                                               THEN ("left"((name)::text, 1) || '.'::text)
                                                           ELSE ''::text
                                                           END) ||
                                                      CASE
                                                          WHEN (length((COALESCE(middlename, ''::character varying))::text) > 0)
                                                              THEN ("left"((middlename)::text, 1) || '.'::text)
                                                          ELSE ''::text
                                                          END)) stored
);

alter table organization.employee
    owner to postgres;

