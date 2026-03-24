create table counter.flow_type
(
    id        smallint default nextval('counter.flow_type_id_seq'::regclass) not null
        constraint pk_type_counter_calc
            primary key,
    name      varchar(150)                                                   not null,
    is_manual boolean
);

alter table counter.flow_type
    owner to postgres;

