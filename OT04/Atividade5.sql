select
p.*,
c.*
from
produto as p
inner join
vendas_has_produto as vhp on p.idproduto = vhp.idproduto
where
;
