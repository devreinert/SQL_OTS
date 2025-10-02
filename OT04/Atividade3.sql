select 
c.*,
p.*
from
produto as p
inner join
categoria as c on p.idcategoria = c.idcategoria
where c.descricao = 'Higiene Pessoal' and p.descricao like '%dental';
