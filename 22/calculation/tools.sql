create table calculation.tools
(
    id             integer default nextval('calculation.tools_id_seq'::regclass) not null
        constraint pk_tools
            primary key,
    name           varchar(200)                                                  not null,
    "current_date" timestamp(3),
    change_date    timestamp(3)
);

alter table calculation.tools
    owner to postgres;

