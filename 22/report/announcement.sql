create table report.announcement
(
    id      integer default nextval('report.announcement_id_seq'::regclass) not null
        constraint pk_announcement
            primary key,
    catalog smallint                                                        not null,
    text    text                                                            not null
);

alter table report.announcement
    owner to postgres;

