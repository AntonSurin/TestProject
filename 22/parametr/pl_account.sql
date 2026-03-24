create table parametr.pl_account
(
    parametr_id integer not null
        constraint pk_pl_account
            primary key
        constraint fk_pl_account_list
            references parametr.list
            on update cascade on delete cascade
);

alter table parametr.pl_account
    owner to postgres;

