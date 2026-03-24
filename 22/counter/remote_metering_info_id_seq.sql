create sequence counter.remote_metering_info_id_seq;

alter sequence counter.remote_metering_info_id_seq owner to postgres;

alter sequence counter.remote_metering_info_id_seq owned by counter.remote_metering_info.id;

