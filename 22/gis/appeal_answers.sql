create table gis.appeal_answers
(
    id                  integer default nextval('gis.appeal_answers_id_seq'::regclass) not null
        constraint pk_appeal_answers
            primary key,
    appeal_id           integer                                                        not null
        constraint fk_appeal_answers_appeals
            references gis.appeals,
    guid                uuid,
    type                integer,
    answer_number       varchar(35),
    answer_send_date    timestamp(3),
    answerer_guid       uuid,
    answer_text         text,
    answer_is_sent      boolean,
    assesment           integer,
    not_required_cause  varchar(250),
    redirected_receiver uuid,
    execution_date      timestamp(3),
    comment             varchar(1000),
    attachment          text,
    organization        uuid,
    change_date         timestamp(3),
    status              integer,
    error_text          text
);

alter table gis.appeal_answers
    owner to postgres;

