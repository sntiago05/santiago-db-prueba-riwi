-- 1. cantidad de ordenes atendidas por tecnico
select t.name, count(w.technician_id)
from riwi_technicians t
         join riwi_work_orders w
              on t.id = w.technician_id
group by t.name;
--2. Historial de servicios realizados por ciudad

select c.name, count(*) as total_servicios
from riwi_cities c
         join riwi_branches b
              on c.id = b.id_city
         join riwi_work_orders wk on b.id = wk.branch_id
group by c.name
order by total_servicios desc;

--3. total de servicios realizados por tipo de servicio
select s.service_type, count(*) as total_realizados
from riwi_services s
group by s.service_type
order by total_realizados desc;
--4. equipos con mayor cantidad de mantenimientos

select e.name as equipement, count(*) total_maintenances
from riwi_services s
         join riwi_work_orders wk on s.id = wk.service_id
         join riwi_equipements e on e.id = s.equipement_id
where service_type = 'Preventive Maintenance'
   or service_type = 'Corrective Maintenance'
group by e.name
order by total_maintenances desc;

-- 5. clientes con mayor numero de ordenes de serivicio

select c.name, count(*) services_orders
from riwi_clients c
         join riwi_services s on c.id = s.id_client
group by c.name
order by services_orders desc;

--6. cantidad de ordenes gestionadas por sede

select b.name, count(*) managed_orders
from riwi_branches b
         join riwi_work_orders wk on b.id = wk.branch_id
group by b.name
order by managed_orders desc;