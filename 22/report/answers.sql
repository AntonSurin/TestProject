create table report.answers
(
    id          integer default nextval('report.answers_id_seq'::regclass) not null
        constraint pk_report_protocol
            primary key,
    question_id integer                                                    not null
        constraint fk_report_protocol_report_protocol_question
            references report.question
            on delete cascade,
    answers     varchar(100)
);

alter table report.answers
    owner to postgres;

