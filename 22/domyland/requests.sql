create table domyland.requests
(
    id                integer default nextval('domyland.requests_id_seq'::regclass) not null
        constraint pk_requests
            primary key,
    version           varchar(50),
    computer_name     varchar(15)                                                   not null,
    message_guid      uuid,
    connection_string text,
    request           text                                                          not null,
    is_automited      boolean                                                       not null
);

alter table domyland.requests
    owner to postgres;

