create table person.agent
(
    id                  integer default nextval('person.agent_id_seq'::regclass) not null
        constraint pk_agent
            primary key,
    contragent_id       integer
        constraint fk_agent_people
            references contragent.list,
    title_id            integer
        constraint fk_agent_title
            references organization.title,
    surname             varchar(250),
    name                varchar(100),
    middlename          varchar(100),
    genitive_surname    varchar(250),
    genitive_name       varchar(100),
    genitive_middlename varchar(100),
    document            varchar(500),
    is_confidant        boolean default false                                    not null,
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

alter table person.agent
    owner to postgres;

