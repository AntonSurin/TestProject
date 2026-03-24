create table adress.post_office
(
    id              integer default nextval('adress.post_office_id_seq'::regclass) not null
        constraint pk_post_office
            primary key,
    post_id         integer                                                        not null
        constraint fk_post_office_post
            references adress.post
            on delete cascade,
    settlement_name varchar(50)                                                    not null,
    address         varchar(100)                                                   not null,
    index           varchar(6)                                                     not null
);

alter table adress.post_office
    owner to postgres;

