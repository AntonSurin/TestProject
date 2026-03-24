create table partner.employee
(
    id                  integer default nextval('partner.employee_id_seq'::regclass) not null
        constraint pk_employee_2
            primary key,
    title_id            integer                                                      not null
        constraint fk_employee_title
            references organization.title,
    partner_id          integer                                                      not null
        constraint fk_employee_provider
            references utility.provider
            on delete cascade,
    surname             varchar(255),
    name                varchar(100),
    middlename          varchar(100),
    sex_id              integer,
    basis               varchar(100),
    genitive_surname    varchar(255),
    genitive_name       varchar(100),
    genitive_middlename varchar(100),
    is_active           boolean,
    full_name           varchar generated always as ((((((surname)::text || ' '::text) || (name)::text) || ' '::text) ||
                                                      (middlename)::text)) stored,
    genitive_full_name  varchar generated always as ((
        ((((genitive_surname)::text || ' '::text) || (genitive_name)::text) || ' '::text) ||
        (genitive_middlename)::text)) stored,
    genitive_short_name varchar generated always as (((((genitive_surname)::text || ' '::text) ||
                                                       CASE
                                                           WHEN (length((genitive_name)::text) > 0)
                                                               THEN ("left"((genitive_name)::text, 1) || '.'::text)
                                                           ELSE ''::text
                                                           END) ||
                                                      CASE
                                                          WHEN (length((genitive_middlename)::text) > 0)
                                                              THEN ("left"((genitive_middlename)::text, 1) || '.'::text)
                                                          ELSE ''::text
                                                          END)) stored,
    short_name          varchar generated always as (((((surname)::text || ' '::text) ||
                                                       CASE
                                                           WHEN (length((name)::text) > 0)
                                                               THEN ("left"((name)::text, 1) || '.'::text)
                                                           ELSE ''::text
                                                           END) ||
                                                      CASE
                                                          WHEN (length((middlename)::text) > 0)
                                                              THEN ("left"((middlename)::text, 1) || '.'::text)
                                                          ELSE ''::text
                                                          END)) stored
);

alter table partner.employee
    owner to postgres;

