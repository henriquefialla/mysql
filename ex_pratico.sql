create database lojainformatica; #cria o banco de dados
use lojainformatica; #usa o banco de dados

create table categorias ( #cria a tabela categorias
id_categoria int primary key, #id categoria é a chave primaria
nome_categoria varchar(50) #permite colocar o nome do produto com limite de 50 caracteres
);

create table produtos ( #cria a tabela produtos
id_produto int primary key, #id produto é a chave primaria
nome_produto varchar (100), #permite colocar o nome do produto com limite de 100 caracteres
quantidade int, #colocar a quantidade
preco decimal (10,2), #colocar o preço com 10 caracteres e 2 numeros após a virgula
id_categoria int, #coloca uma coluna com a chave primaria da outra tabela
foreign key (id_categoria) references categorias(id_categoria) #puxa a chave primaria da outra e transforma em chave estrangeira
);

insert into categorias values #inserindo valores na tabela categorias
(1, 'Computadores'),
(2, 'Periféricos'),
(3, 'Armazenamento'),
(4, 'Acessórios'),
(5, 'Impressão');

insert into produtos values #inserindo valores na tabela produtos
(1, 'Notebook', 50, 3500, 1),
(2, 'Mouse sem fio', 200, 85.9, 2),
(3, 'SSD 480GB', 80, 299.9, 3),
(4, 'Teclado mecânico', 120, 250, 2),
(5, 'Cabo HDMI', 300, 35.5, 4),
(6, 'impressora laser', 25, 1200, 5),
(7, 'Computador desktop', 40, 2800, 1);

select p.nome_produto, c.nome_categoria #mostra o nome de cada produto e o nome da categoria à qual ele pertence.
from produtos p
inner join categorias c on  p.id_categoria = c.id_categoria;

select c.nome_categoria, sum(p.quantidade) as total_produtos #mostra a quantidade total de produtos cadastrados em cada categoria, considerando a soma dos valores da coluna quantidade.
from categorias c
inner join produtos p on c.id_categoria = p.id_categoria
group by c.nome_categoria;


select nome_produto, preco from produtos #mostra apenas produtos com preço maior que 200
where preco > '200.00';

select nome_produto from produtos #mostra os nomes dos produtos e ordena por preco em ordem descendente
order by preco desc;

select sum(quantidade*preco) as valor_total_estoque
from produtos; # mostra o valor total do estoque da loja, considerando a quantidade disponível de cada produto multiplicada pelo seu preço de cada unidade.

update produtos #altera a descrição do produto
set nome_produto = 'Mouse sem fio ergonômico'
where id_produto = 2;

delete from produtos where id_categoria = 4; #exclui os produtos q são da categoria acessorios
delete from categorias where nome_categoria = 'Acessórios'; #exclui a categoria acessorios


drop table produtos; #exclui a tabela produtos
drop table categorias; #exclui a tabela categorias

drop database lojainformatica; #exclui o banco de dados lojainformatica





