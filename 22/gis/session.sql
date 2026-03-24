create table gis.session
(
    session_id integer not null
        constraint pk_session_1
            primary key
);

alter table gis.session
    owner to postgres;

