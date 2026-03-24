create table input.counter
(
    id            integer default nextval('input.counter_id_seq'::regclass) not null
        constraint pk_counter
            primary key,
    input_id      integer                                                   not null
        constraint fk_counter_list
            references input.list
            on update cascade on delete cascade,
    sublist_id    integer                                                   not null,
    counter_id    integer                                                   not null,
    parametr_name varchar(20)
);

alter table input.counter
    owner to postgres;

