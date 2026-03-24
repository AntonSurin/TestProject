create table "group".parametr
(
    id          integer default nextval('"group".parametr_id_seq'::regclass) not null
        constraint pk_parametr
            primary key,
    group_id    integer                                                      not null
        constraint fk_parametr_group
            references "group".list
            on update cascade on delete cascade,
    parametr_id integer                                                      not null
        constraint fk_parametr_parametr
            references parametr.list
            on update cascade on delete cascade,
    value       integer
);

alter table "group".parametr
    owner to postgres;

