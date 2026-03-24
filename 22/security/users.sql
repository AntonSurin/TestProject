create table security.users
(
    id          integer default nextval('security.users_id_seq'::regclass) not null
        constraint pk_users
            primary key
        constraint fk_users_users
            references security.users,
    login       varchar(50)                                                not null,
    password    varchar(50)                                                not null,
    role_id     integer                                                    not null
        constraint fk_users_role
            references security.role
            on delete cascade,
    employee_id integer
);

alter table security.users
    owner to postgres;

