create table law.judge
(
    id               integer default nextval('law.judge_id_seq'::regclass) not null
        constraint pk_judge
            primary key,
    judicial_area_id integer                                               not null
        constraint fk_judicial_area
            references law.judicial_area,
    fio              varchar(50)                                           not null,
    dative_fio       varchar(55)                                           not null
);

alter table law.judge
    owner to postgres;

