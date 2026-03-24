create function getdate() returns timestamp without time zone
    immutable
    language sql
as
$$select now()$$;

alter function getdate() owner to postgres;

