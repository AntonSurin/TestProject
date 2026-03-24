create table utility.warnings
(
    id           integer default nextval('utility.warnings_id_seq'::regclass) not null
        constraint pk_warnings
            primary key,
    sublist_id   integer                                                      not null
        constraint fk_warnings_sub_list
            references utility.sublist
            on update cascade,
    first_more   numeric(13, 5),
    first_color  integer,
    second_more  numeric(13, 5),
    second_color integer,
    max_flow     numeric(13, 5)
);

alter table utility.warnings
    owner to postgres;

