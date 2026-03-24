create function person.owner(_account_id integer, OUT _name text) returns text
    language plpgsql
as
$$
begin
	
	_name =	(
				select string_agg(cl.full_name , ',')
				from contragent.list cl
					inner join contragent.account ca on ca.contragent_id = cl.id
					inner join contragent.owner_documents od on od.contragent_account_id = ca.id
				where account_id = _account_id
					and ca.is_responsible = true 
					and od.date_end is null
			);

end;
$$;

comment on function person.owner(integer, out text) is '=============================================
 Author:		Глещинский Д.В.
 Create date: 19.12.2014
 Description:	Список собственников квартиры
 =============================================';

alter function person.owner(integer, out text) owner to postgres;

