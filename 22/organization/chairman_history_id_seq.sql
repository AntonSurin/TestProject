create sequence organization.chairman_history_id_seq;

alter sequence organization.chairman_history_id_seq owner to postgres;

alter sequence organization.chairman_history_id_seq owned by organization.chairman_history.id;

