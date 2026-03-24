create sequence service.task_id_seq;

alter sequence service.task_id_seq owner to postgres;

alter sequence service.task_id_seq owned by service.task.id;

