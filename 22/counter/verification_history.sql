create table counter.verification_history
(
    id                    integer      default nextval('counter.verification_history_id_seq'::regclass) not null
        constraint pk__verifica__3214ec076e0c4fd8
            primary key,
    counter_id            integer                                                                       not null
        constraint fk_verification_history_counter
            references counter.list
            on delete cascade,
    created_at            timestamp(6) default now()                                                    not null,
    session_id            integer                                                                       not null
        constraint fk_verification_history_session
            references security.session,
    verification_date     timestamp(6)                                                                  not null,
    verification_interval integer,
    resource              smallint
);

alter table counter.verification_history
    owner to postgres;

