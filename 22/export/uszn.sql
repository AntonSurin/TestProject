create table export.uszn
(
    id              integer default nextval('export.uszn_id_seq'::regclass) not null
        constraint pk_uszn
            primary key,
    script          text                                                    not null,
    field_condition varchar(100)                                            not null,
    encoding        smallint                                                not null
);

alter table export.uszn
    owner to postgres;

