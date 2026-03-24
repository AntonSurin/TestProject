create table recalculation.annotation
(
    root_id integer not null
        constraint pk_re_calculation_annotation
            primary key
        constraint fk_re_calculation_annotation_root
            references recalculation.root
            on delete cascade,
    text    varchar(500)
);

alter table recalculation.annotation
    owner to postgres;

