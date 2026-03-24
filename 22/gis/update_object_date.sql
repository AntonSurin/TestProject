create table gis.update_object_date
(
    id             integer default nextval('gis.update_object_date_id_seq'::regclass) not null
        constraint pk_objects
            primary key,
    object_id      integer                                                            not null,
    type           integer                                                            not null,
    date_of_change timestamp(3),
    date_of_upload timestamp(3)
);

alter table gis.update_object_date
    owner to postgres;

