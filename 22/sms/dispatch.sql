create table sms.dispatch
(
    id         integer default nextval('sms.dispatch_id_seq'::regclass) not null
        constraint pk_dispatch
            primary key,
    batch_id   integer                                                  not null
        constraint fk_dispatch_batch
            references sms.batch
            on delete cascade,
    account_id integer                                                  not null
        constraint fk_dispatch_account
            references adress.account,
    guid       uuid                                                     not null,
    phones     varchar(100)                                             not null,
    count      integer,
    debt       numeric(9, 2),
    status     smallint,
    cost       numeric(5, 2),
    sms_amount integer
);

alter table sms.dispatch
    owner to postgres;

