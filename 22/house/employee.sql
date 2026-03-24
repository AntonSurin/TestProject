create table house.employee
(
    id          integer default nextval('house.employee_id_seq'::regclass) not null
        constraint pk_employee_1
            primary key,
    house_id    integer                                                    not null
        constraint fk_employee_house
            references adress.house,
    employee_id integer                                                    not null
        constraint fk_employee_employee1
            references organization.employee
);

alter table house.employee
    owner to postgres;

