create table documents.charter_sublist
(
    id           integer default nextval('documents.charter_sublist_id_seq'::regclass) not null
        constraint pk_charter_sublist
            primary key,
    charter_id   integer                                                               not null
        constraint fk_charter_sublist_charter
            references documents.charter
            on delete cascade,
    sublist_guid uuid                                                                  not null,
    sublist_code varchar(50)                                                           not null,
    start_date   date                                                                  not null,
    end_date     date                                                                  not null,
    is_house     boolean                                                               not null,
    house_id     integer                                                               not null
);

alter table documents.charter_sublist
    owner to postgres;

