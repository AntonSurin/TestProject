create function period.get_work_period_id(OUT period_id integer) returns integer
    language plpgsql
as
$$
begin

	period_id =	(
					select id 
					from "period".list 
					where is_working = true
				);
			
	return;

end;
$$;

alter function period.get_work_period_id(out integer) owner to postgres;

