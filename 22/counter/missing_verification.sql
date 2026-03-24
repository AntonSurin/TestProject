create table counter.missing_verification
(
    counter_id             integer      not null
        constraint pk_missing_verification
            primary key
        constraint fk_missing_verification_list
            references counter.list,
    reason                 varchar(100),
    verification_date      date,
    last_update_date       timestamp(3) not null,
    verification_id        bigint,
    next_verification_date date,
    is_ignore              boolean
);

alter table counter.missing_verification
    owner to postgres;

