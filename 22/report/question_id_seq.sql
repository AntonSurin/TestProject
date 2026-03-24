create sequence report.question_id_seq;

alter sequence report.question_id_seq owner to postgres;

alter sequence report.question_id_seq owned by report.question.id;

