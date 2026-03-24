create sequence "1c".snapshot_history_id_seq;

alter sequence "1c".snapshot_history_id_seq owner to postgres;

alter sequence "1c".snapshot_history_id_seq owned by "1c".snapshot_history.id;

