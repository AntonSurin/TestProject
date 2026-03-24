create table gis.answerer_list
(
    id   integer default nextval('gis.answerer_list_id_seq'::regclass) not null
        constraint pk_answerer_list
            primary key,
    name varchar(320)                                                  not null,
    guid uuid                                                          not null
);

alter table gis.answerer_list
    owner to postgres;

