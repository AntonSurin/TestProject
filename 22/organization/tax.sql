create table organization.tax
(
    id              integer default nextval('organization.tax_id_seq'::regclass) not null
        constraint pk_tax
            primary key,
    date            timestamp(6)                                                 not null,
    session_id      integer
        constraint fk_tax_session
            references security.session,
    organization_id integer                                                      not null
        constraint fk_tax_list
            references organization.list,
    period_start_id integer                                                      not null
        constraint fk_tax_list1
            references period.list,
    period_end_id   integer
        constraint fk_tax_list2
            references period.list,
    tax_type        smallint                                                     not null,
    vat_type        integer                                                      not null
);

alter table organization.tax
    owner to postgres;

create unique index tax_ix_tax
    on organization.tax (organization_id, period_start_id);

