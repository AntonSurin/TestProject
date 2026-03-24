create table law.installment
(
    id        integer default nextval('law.installment_id_seq'::regclass) not null
        constraint pk_installment
            primary key,
    folder_id integer
        constraint fk_installment_folder
            references law.folder,
    date      date,
    sum       numeric(15, 2)
);

alter table law.installment
    owner to postgres;

