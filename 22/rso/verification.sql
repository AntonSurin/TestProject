create table rso.verification
(
    period_id  integer        not null
        constraint fk_verification_list
            references period.list,
    house_id   integer        not null
        constraint fk_verification_house
            references adress.house,
    sublist_id integer        not null
        constraint fk_verification_sublist
            references utility.sublist,
    volume     numeric(11, 5) not null,
    sum        numeric(11, 2) not null,
    constraint pk_verification
        primary key (period_id, house_id, sublist_id)
);

alter table rso.verification
    owner to postgres;

