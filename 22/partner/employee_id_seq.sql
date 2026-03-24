create sequence partner.employee_id_seq;

alter sequence partner.employee_id_seq owner to postgres;

alter sequence partner.employee_id_seq owned by partner.employee.id;

