create table exchange.ftp_tool
(
    id            integer default nextval('exchange.ftp_tool_id_seq'::regclass) not null
        constraint pk_exchange_ftp_tool
            primary key,
    url_string    varchar(100),
    user_login    varchar(100),
    user_password varchar(100),
    use_passive   boolean
);

alter table exchange.ftp_tool
    owner to postgres;

