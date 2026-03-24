create table report.announcement_binding
(
    id              integer default nextval('report.announcement_binding_id_seq'::regclass) not null
        constraint pk_announcement_binding
            primary key,
    announcement_id integer                                                                 not null
        constraint fk_announcement_binding_announcement
            references report.announcement
            on delete cascade,
    entity_id       integer                                                                 not null
);

alter table report.announcement_binding
    owner to postgres;

