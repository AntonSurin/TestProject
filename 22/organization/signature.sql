create table organization.signature
(
    id       smallint default nextval('organization.signature_id_seq'::regclass) not null
        constraint pk_signature
            primary key,
    name     varchar(100)                                                        not null,
    order_id smallint                                                            not null
);

alter table organization.signature
    owner to postgres;

