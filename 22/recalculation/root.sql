create table recalculation.root
(
    id                    integer default nextval('recalculation.root_id_seq'::regclass) not null
        constraint pk_root
            primary key,
    name                  varchar(4000)                                                  not null,
    date                  date                                                           not null,
    period_id             integer                                                        not null
        constraint fk_root_list
            references period.list
            on update cascade,
    type                  smallint                                                       not null
        constraint fk_root_type
            references recalculation.type
            on update cascade,
    rules                 integer                                                        not null,
    odn                   boolean                                                        not null,
    period_begin          integer                                                        not null,
    period_end            integer                                                        not null,
    session_id            integer
        constraint fk_root_session
            references security.session,
    is_use_volume_in_calc boolean default false                                          not null
);

alter table recalculation.root
    owner to postgres;

create index root_ix_root_period_id
    on recalculation.root (period_id, type) include (period_begin, period_end);

