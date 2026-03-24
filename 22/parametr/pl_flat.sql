create table parametr.pl_flat
(
    parametr_id integer not null
        constraint pk_pl_apartment
            primary key
        constraint fk_pl_apartment_list
            references parametr.list
            on update cascade on delete cascade
);

alter table parametr.pl_flat
    owner to postgres;

