create view most_repair_equipements as
select e.name, count(*) total_repairs
from riwi_equipements e
         join riwi_services s on e.id = s.equipement_id
where s.service_type = 'Repair'
group by e.name
order by total_repairs desc;

select *
from most_repair_equipements;

create view clients_more_expensess as
select c.name, Sum(s.cost) as total_cost
from riwi_clients c
         join riwi_services s on c.id = s.id_client
group by c.name
order by total_cost desc;

select *
from clients_more_expensess;