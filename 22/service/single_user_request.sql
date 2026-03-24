create table service.single_user_request
(
    id               integer default nextval('service.single_user_request_id_seq'::regclass) not null
        constraint pk_single_user_request
            primary key,
    employee_id      integer,
    machine_name     varchar(15)                                                             not null,
    mac_address_hash integer                                                                 not null,
    reason           smallint                                                                not null,
    start_time       timestamp(3)                                                            not null,
    end_time         timestamp(3)                                                            not null,
    session_id       integer
        constraint fk_single_user_request_session
            references security.session,
    is_active        integer generated always as (
        CASE
            WHEN (end_time > getdate()) THEN 1
            ELSE 0
            END) stored
);

alter table service.single_user_request
    owner to postgres;

create index single_user_request_idx_mach_name_mac_adr_time
    on service.single_user_request (machine_name, mac_address_hash, start_time, end_time) include (id, employee_id, reason);

