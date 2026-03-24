create sequence house.employee_id_seq;

alter sequence house.employee_id_seq owner to postgres;

alter sequence house.employee_id_seq owned by house.employee.id;

