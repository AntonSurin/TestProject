create sequence organization.employee_id_seq;

alter sequence organization.employee_id_seq owner to postgres;

alter sequence organization.employee_id_seq owned by organization.employee.id;

