create table domyland.account
(
    id          integer default nextval('domyland.account_id_seq'::regclass) not null
        constraint pk_account_5
            primary key,
    account_id  integer                                                      not null,
    domyland_id uuid                                                         not null,
    status      boolean                                                      not null
);

alter table domyland.account
    owner to postgres;

