create table parametr.input_sub_list
(
    id         integer default nextval('parametr.input_sub_list_id_seq'::regclass) not null
        constraint pk_input_sub_list_1
            primary key,
    sublist_id integer                                                             not null
        constraint fk_input_sub_list_sub_list
            references utility.sublist,
    name       varchar(50)                                                         not null
);

alter table parametr.input_sub_list
    owner to postgres;

