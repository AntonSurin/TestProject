create sequence house.lift_id_seq;

alter sequence house.lift_id_seq owner to postgres;

alter sequence house.lift_id_seq owned by house.lift.id;

