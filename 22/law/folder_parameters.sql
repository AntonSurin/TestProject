create table law.folder_parameters
(
    id                       integer default nextval('law.folder_parameters_id_seq'::regclass) not null
        constraint pk__folder_pa__3214ec279a3e6e71
            primary key,
    folder_id                integer                                                           not null
        constraint fk_folder_parameters_folder
            references law.folder
            on delete cascade,
    debt_balance_rules       smallint                                                          not null,
    is_use_fine_rate_history boolean                                                           not null,
    date_fine_calc           date                                                              not null
);

alter table law.folder_parameters
    owner to postgres;

