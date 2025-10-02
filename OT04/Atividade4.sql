select 
p.*
from
produto as p
inner join
categoria as c on p.idcategoria = c.idcategoria
where p.idcategoria = 1 or p.idcategoria = 2;
