create table adress.house_visibility
(
    id         integer default nextval('adress.house_visibility_id_seq'::regclass) not null
        constraint pk_adress_house_visibility
            primary key,
    house_id   integer                                                             not null
        constraint fk_adress_house_visibility_to_adress_house
            references adress.house
            on delete cascade,
    user_id    integer                                                             not null
        constraint fk_adress_house_visibility_to_security_users
            references security.users
            on delete cascade,
    is_visible boolean default true                                                not null
);

alter table adress.house_visibility
    owner to postgres;

