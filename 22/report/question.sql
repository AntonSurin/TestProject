create table report.question
(
    id        integer default nextval('report.question_id_seq'::regclass) not null
        constraint pk_table_1_1
            primary key,
    voting_id integer                                                     not null
        constraint fk_report_protocol_question_report_protocol_question
            references report.voting
            on delete cascade,
    question  varchar(4000)                                               not null,
    comment   varchar(4000)
);

alter table report.question
    owner to postgres;

create index question_ix_report_protocol_question
    on report.question (id);

