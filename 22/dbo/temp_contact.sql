create table dbo.temp_contact
(
    id          integer default nextval('dbo.temp_contact_id_seq'::regclass) not null
        constraint pk_client_account
            primary key,
    entity_type varchar(20)                                                  not null,
    object_id   integer                                                      not null,
    number      varchar(1000)
);

alter table dbo.temp_contact
    owner to postgres;

