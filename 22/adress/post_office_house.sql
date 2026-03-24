create table adress.post_office_house
(
    id             integer default nextval('adress.post_office_house_id_seq'::regclass) not null
        constraint pk_post_office_house
            primary key,
    post_office_id integer
        constraint fk_post_office_house_post_office
            references adress.post_office
            on delete cascade,
    index          varchar(6)
);

alter table adress.post_office_house
    owner to postgres;

