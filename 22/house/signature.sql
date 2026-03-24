create table house.signature
(
    id           integer default nextval('house.signature_id_seq'::regclass) not null
        constraint pk_house_signature
            primary key,
    house_id     integer                                                     not null,
    employee_id  integer                                                     not null,
    signature_id integer                                                     not null
);

alter table house.signature
    owner to postgres;

