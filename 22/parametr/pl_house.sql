create table parametr.pl_house
(
    parametr_id integer not null
        constraint pk_pl_house
            primary key
        constraint fk_pl_house_list
            references parametr.list
            on update cascade on delete cascade
);

alter table parametr.pl_house
    owner to postgres;

