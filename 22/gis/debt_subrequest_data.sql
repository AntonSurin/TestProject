create table gis.debt_subrequest_data
(
    id              integer default nextval('gis.debt_subrequest_data_id_seq'::regclass) not null
        constraint pk_debt_subrequest_data
            primary key,
    subrequest_guid uuid                                                                 not null,
    request_guid    uuid                                                                 not null,
    request_number  varchar(30)                                                          not null,
    debt_address_id integer                                                              not null
        constraint fk_debt_subrequest_data_debt_address
            references gis.debt_address,
    period_id       integer                                                              not null,
    status          smallint                                                             not null,
    sent_date       date                                                                 not null,
    response_date   date                                                                 not null,
    is_responce     boolean                                                              not null,
    is_debt         boolean                                                              not null,
    description     varchar(1000)
);

alter table gis.debt_subrequest_data
    owner to postgres;

