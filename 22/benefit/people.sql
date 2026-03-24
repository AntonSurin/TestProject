create table benefit.people
(
    id            integer default nextval('benefit.people_id_seq'::regclass) not null
        constraint pk_people_1
            primary key,
    account_id    integer                                                    not null,
    contragent_id integer                                                    not null,
    benefit_id    integer                                                    not null
        constraint fk_people_list
            references benefit.list
            on update cascade on delete cascade,
    count_benefit integer,
    date_begin    date,
    date_end      date,
    base          varchar(150)
);

alter table benefit.people
    owner to postgres;

