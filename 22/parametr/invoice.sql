create table parametr.invoice
(
    id            integer default nextval('parametr.invoice_id_seq'::regclass) not null
        constraint pk_invoice
            primary key,
    parametr_name varchar(50),
    display_name  varchar(100),
    name          varchar(50),
    input_name    varchar(50),
    sublist_id    integer,
    unit_id       integer,
    is_active     boolean default false                                        not null
);

alter table parametr.invoice
    owner to postgres;

