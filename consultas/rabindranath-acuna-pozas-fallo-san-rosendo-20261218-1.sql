-- Oro 2026-12-16T04:17:27+00:00; declaraciones y vínculo social, no sentencia.
select d.source_id,d.declaration_date,d.institution,d.position,c.company_rut,c.legal_name,c.quantity,c.is_controlling
from declaration d join company c using(declaration_id) join person p using(person_id)
where p.full_name='RABINDRANATH ACUÑA OLATE' and c.company_rut='76201674'
order by d.declaration_date;
