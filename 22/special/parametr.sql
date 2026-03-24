create table special.parametr
(
    xml_data                    xml                                                           not null,
    annotation                  text,
    documents_accounting_date   timestamp(3),
    documents_accounting_period integer,
    report_options              text,
    online_exhange_rule         smallint default 0,
    database_guid               uuid     default gen_random_uuid()                            not null,
    unique_database_guid        uuid     default '00000000-0000-0000-0000-000000000000'::uuid not null
);

alter table special.parametr
    owner to postgres;

