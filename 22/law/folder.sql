create table law.folder
(
    id              integer default nextval('law.folder_id_seq'::regclass) not null
        constraint pk_folder
            primary key,
    account_id      integer                                                not null
        constraint fk_folder_account
            references adress.account,
    number          integer                                                not null,
    date_begin      date                                                   not null,
    date_end        date,
    is_open         boolean,
    period_id       integer                                                not null,
    is_utility_on   boolean default true                                   not null,
    block_id        integer default 1                                      not null,
    judicial_sector varchar(20),
    period_begin    integer                                                not null
);

alter table law.folder
    owner to postgres;

