create table security.session
(
    id                integer default nextval('security.session_id_seq'::regclass) not null
        constraint pk_session
            primary key,
    computer_name     varchar(15)                                                  not null,
    start_time        timestamp(3)                                                 not null,
    end_time          timestamp(3)                                                 not null,
    user_id           integer,
    employee_id       integer,
    client_version    varchar(15),
    os_version        varchar(100),
    support_user_guid uuid,
    mac_address       integer,
    process_id        integer,
    is_closed         boolean default false                                        not null,
    is_active         integer generated always as (
        CASE
            WHEN (end_time > getdate()) THEN 1
            ELSE 0
            END) stored
);

alter table security.session
    owner to postgres;

create index session_idx_session_computer_name_time
    on security.session (computer_name, start_time, end_time) include (id, user_id, employee_id);

