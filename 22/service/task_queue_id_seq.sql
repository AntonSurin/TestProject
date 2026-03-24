create sequence service.task_queue_id_seq;

alter sequence service.task_queue_id_seq owner to postgres;

alter sequence service.task_queue_id_seq owned by service.task_queue.id;

