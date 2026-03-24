create table tarif.house_tarif
(
    id         integer  default nextval('tarif.house_tarif_id_seq'::regclass) not null
        constraint pk_house_tarif
            primary key,
    house_id   integer                                                        not null
        constraint fk_house_tarif_to_adress_house
            references adress.house,
    tarif_id   integer                                                        not null
        constraint fk_house_tarif_to_tarif_list
            references tarif.list,
    number     smallint default 0                                             not null,
    date_begin date                                                           not null,
    date_end   date
);

alter table tarif.house_tarif
    owner to postgres;

create index house_tarif_ix_house_tarif_date
    on tarif.house_tarif (date_end, date_begin) include (id, house_id, tarif_id);

create index house_tarif_ix_house_tarif_house_id_date
    on tarif.house_tarif (house_id, date_end, date_begin) include (id, tarif_id);

create index house_tarif_ix_house_tarif_tarif_id
    on tarif.house_tarif (tarif_id) include (house_id, number, date_end);

