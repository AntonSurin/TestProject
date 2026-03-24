create table adress.message
(
    id           integer default nextval('adress.message_id_seq'::regclass) not null
        constraint pk_message
            primary key,
    house_id     integer                                                    not null
        constraint fk_message_house
            references adress.house
            on delete cascade,
    period_begin integer                                                    not null,
    period_end   integer,
    message      varchar(8000)                                              not null
);

alter table adress.message
    owner to postgres;

