create sequence law.judge_id_seq;

alter sequence law.judge_id_seq owner to postgres;

alter sequence law.judge_id_seq owned by law.judge.id;

