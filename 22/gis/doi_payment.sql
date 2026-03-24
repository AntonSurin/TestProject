create table gis.doi_payment
(
    id              integer default nextval('gis.doi_payment_id_seq'::regclass) not null
        constraint pk_doi_payment
            primary key,
    doi_contract_id integer                                                     not null
        constraint fk_doi_payment_doi_contract_data
            references gis.doi_contract_data,
    guid            uuid,
    date_from       timestamp(3)                                                not null,
    date_to         timestamp(3)                                                not null,
    bill            numeric(10, 2)                                              not null,
    debt            numeric(10, 2)                                              not null,
    paid            numeric(10, 2),
    status_gis      integer,
    date_from_gis   timestamp(3),
    date_to_gis     timestamp(3),
    bill_gis        numeric(10, 2),
    debt_gis        numeric(10, 2),
    paid_gis        numeric(10, 2)
);

alter table gis.doi_payment
    owner to postgres;

