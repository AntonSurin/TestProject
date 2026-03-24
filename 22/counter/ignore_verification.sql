create table counter.ignore_verification
(
    counter_id        integer      not null
        constraint pk_ignore_verification
            primary key
        constraint fk_ignore_verification_list
            references counter.list
            on delete cascade,
    verification_id   bigint       not null,
    verification_date date,
    last_update_date  timestamp(3) not null,
    reason            varchar(100)
);

alter table counter.ignore_verification
    owner to postgres;

