# **MySQL**

### Charset (Conjunto de Caracteres)
- Uso em Bancos de Dados: Ao criar uma tabela ou banco de dados, especificar o conjunto de caracteres determina que tipos de caracteres podem ser armazenados. Por exemplo, UTF-8 é um conjunto de caracteres popular que pode representar quase todos os caracteres usados nas línguas escritas humanas, tornando-o uma escolha comum para bancos de dados que precisam armazenar textos multilíngues.

#### Collation (Regras de Comparação e Ordenação)
- Uso em Bancos de Dados: Ao especificar uma collation para uma coluna de texto em um banco de dados, você define como as consultas que usam operações como `ORDER BY` e `WHERE` (para comparações de igualdade e diferença) tratarão os dados. Por exemplo, uma collation que não é sensível a maiúsculas e minúsculas tratará as letras 'A' e 'a' como equivalentes, enquanto uma collation sensível a maiúsculas e minúsculas não o fará.
  utf8_unicode_ci
- Características: Também para UTF-8, é mais precisa na comparação de caracteres internacionais que `utf8_general_ci`, seguindo o padrão Unicode para comparação de caracteres. É case-insensitive e leva em conta diferenças de acentuação na ordenação.
- Vantagens: Melhor suporte para comparação de caracteres em diversos idiomas, mas pode ser ligeiramente mais lenta do que collations mais simples devido à complexidade adicional.

## Relacionamentos e chaves
### Chave Primaria (primary key)
É a criação de um ID unico para cada linha de uma tabela.
*    Ex: Tabela clientes -> cliente_id (PK)
### Chave Estrangeira (foreign key)
É uma coluna em uma tabela B que aponta para a primary key da tabela A
    Ex: Tabela pedido -> pedido_id (PK) -> cliente_id (FK)
### Unica, composta e candidata
*   Única: é para colunas em que os dados informados devem ser únicos e pertencer a somente um ID, outro ID dessa tabela não pode ter as mesmas informações, como email por exemplo.
*   Composta: é para situações em que precisamos de duas colunas para ser um identificador unico, por exemplo, temos uma pizza_id e temos um ingrediente_id em uma tabela, porém não conseguimos relacionar que tal ingrediente vai em tal pizza, para conseguirmos identificar isso podemos escolher pizza_ingredientes para ser a chave primária, onde informamos que as duas colunas formam a chave.
*   Candidata: é uma coluna em que seus dados devem ser únicos, que teria potencial para se tornar uma chave primária pois seu valor é unico, por exemplo em tabela de pessoas, podemos ter o cpf e o rg como candidatas pois sao valores únicos, e os dois conseguem identificar a pessoa.
### One to One (um para um)
É uma comunicação feita apenas entre duas entidades, onde uma entidade de uma tabela pode ser conectada somente a uma entidade de outra tabela. Para definir uma relação 1:1 basta criar uma primary key em uma tabela A e criar outra tabela B com uma primary key e referenciar a primary key da tabela A (chave estrangeira)
### One to Many (um para muitos)
É uma comunicação feita entre duas tabelas, porém uma linha da tabela A se relaciona com diversas linhas da tabela B. Por exemplo: temos o cliente_id que é único que pode se relacionar com pedido sendo uma fk, pois um cliente pode ter mais de um pedido, mas um pedido não pode se relacionar com mais de um cliente.
### Many to many (muitos para muitos)
É uma comunicação feita entre linhas da tabela A com linhas da tabela B, por meio de uma tabela c como por exemplo: onde um estudante pode estar matriculado em vários cursos diferentes e um curso pode ter várias matrículas de alunos.

### Tipos de dados

#### Numéricos
- `INT`: tipo de dado inteiro que pode ser assinado (negativo e positivo) ou não assinado (apenas positivo)
- `TINYINT`, `SMALLINT`, `MEDIUMINT`, `BIGINT`: variações do tipo inteiro que oferecem intervalos de valores diferentes.
    - TINYINT: utilizado para valores booleanos (0 ou 1)
- `FLOAT`, `DOUBLE`: tipos de dados de ponto flutuante para armazenamento de números reais, com DOUBLE oferecendo maior precisão.
- `DECIMAL`: utilizado para valores decimais exatos, como valores monetários.

#### Data e Hora
- `DATE`: armazena datas no formato AAAA-MM-DD
- `TIME`: representa horários no formato HH:MM:SS
- `DATATIME`: combinação de data e hora, útil para registrar eventos exatos no tempo.
- `TIMESTAMP`: é semelhante a datatime, mas usado para rastrear mudanças em registros, ele é atualizado automaticamente quando o registro é modificado
- `YEAR`: armazena um ano no formato AA ou AAAA.

#### String
- `CHAR` e `VARCHAR`: são usados para armazenar cadeias de caracteres, char para comprimentos fixos e varchar para comprimentos variáveis.
- `TEXT`: para textos longos, como comentários ou artigos. Existem variações como TINYTEXT, `MEDIUMTEXT` e `LONGTEXT`, que diferenciam pelo tamanho máximo do texto que podem armazenar.
- `BINARY` e `VARBINARY`: são semelhantes a char e varchar mas para dados binários.

#### Dados especiais - Conjuntos e enumerações
São úteis para armazenar informações geográficas, como pontos, linhas e polígonos. São essenciais para aplicações que realizam cálculos geográficos ou armazenam dados de localização.
- `ENUM`: permite definir uma lista de possíveis valores em uma coluna e cada registro nessa coluna deve ser um desses valores ou NULL.
- `SET`: semelhante ao enum mas permite armazenar zero ou mais valores de uma lista predefinida.

#### Tipos de dados para Chaves Primária
- inteiro - pode utilizar função AUTO_INCREMENT, vai criando ids automaticamente.
- uuid: combinação de letras e números
- char, varchar
  **chaves compostas:** formadas por informações de duas ou mais colunas, são úteis quando a unicidade de cada valor depende de uma combinação de informações que estão em diferentes colunas. As consultas ficam mais complexas quando utilizado esse tipo de chave primária.

## **Manipulação de Dados**
### `SELECT`
Utilizado para consultar dados de uma ou mais tabelas, ele não altera informações do banco apenas exibe. Sintaxe básica:
```sql
SELECT * FROM tabela;
```
- Asterisco (\*): utilizado para selecionar todas as colunas disponíveis na tabela.
- DISTINCT: cláusula que remove duplicatas do conjunto de resultados e mostra apenas valores únicos.
    - Ex: `SELECT DISTINCT coluna_nome FROM tabela;`
### `SET`
Especifica as colunas a serem alteradas com seus novos valores, múltiplas colunas podem ser atualizadas, basta separar por vírgula.

### `WHERE`
Se a condição for omitida, todos os registros da tabela serão atualizados
  Por segurança é recomendado utilizar um select antes de um update para garantir que apenas os dados desejados serão modificados. Exemplo de utilização: 
```sql
SELECT * FROM reservas 
WHERE reserva_id = 10004;
```
### `JOINS`
Conecta linhas de duas tabelas criando um conjunto de resultados que inclui todas as colunas das tabelas envolvidas. Existem outros tipos:
*   Cross Join: é quando juntamos duas tabelas e multiplicamos todo o conteúdo de uma pela outra, isso acaba resultando em um número enorme de linhas. É utilizado somente em casos específicos. Um exemplo base: 

`SELECT * FROM reservas, hospedagens;`
*   LeftJoin: retorna todas as linhas da tabela à esquerda e as linhas correspondentes da tabela à direita. se não houver correspondência o resultado é NULL no lado direito. Exemplo:
``` sql
SELECT * FROM reservas r
LEFT JOIN hospedagens h 
ON r.hospedagem_id = h.hospedagem_id;
```
*   Right Join: é o inverso do left join, retorna todas as linhas da tabela à direita e as correspondentes da tabela à esquerda.
```sql
SELECT * FROM reservas r
RIGHT JOIN hospedagens h 
ON r.hospedagem_id = h.hospedagem_id;
```
A diferença entre essas duas consultas é de que na consulta left consta somente as hospedagens que possuem reservas associadas a ela, já na consulta right lista todas as hospedagens, mesmo que não tenha reservas.

*   Inner Join: que retorna apenas linhas que tem correspondência em ambas as telas. É o tipo mais comum de join. Exemplo: 
```sql
SELECT * FROM reservas r
JOIN hospedagens h 
ON r.hospedagem_id = h.hospedagem_id;
```
*   Full Outer Join: combina left join e right join, retorna todas as linhas quando há uma correspondência em uma das tabelas. Ele diretamente não é suportado pelo MySQL, porém é possível simular esse comportamento com UNION.
    *   Utilizado para combinar dados relacionados armazenados em tabelas separadas, como clientes e pedidos, onde cada pedido está associado a um cliente em específico.
    *   Para realizar análises que requerem a combinação de múltiplas fontes de dados
    *   Para enriquecer conjuntos de resultados com informações adicionais de tabelas relacionadas.
  
*   Union: combina dados de tabelas em que sejam do mesmo tipo de dado, removendo dados duplicados, que estariam em ambas as tabelas antes da combinação. 
*   Union All: combina dados de tabelas em que sejam do mesmo tipo de dado porém não remove os dados duplicados. 

### `AS` (aliases)
Nome temporário dado a uma tabela ou coluna durante a duração da query, são utilizadas para deixar os nomes de colunas mais claras, encurtar nomes de tabelas para facilitar joins, etc.
- Colunas: para renomear o cabeçalho de saída de um conjunto de resultados, é útil ao realizar cálculos ou usar funções de agregação
    - Ex: `SELECT coluna_nome AS nome FROM table_name;`
- Tabelas: para se referir a uma tabela por um nome abreviado, são essenciais nas joins para evitar digitar repetidamente os nomes completos das tabelas
    - Ex: `SELECT c.cliente_nome FROM clientes AS c;`
### `ALTER`
Modifica estrutura de tabelas existentes em um banco, pode ser aplicada de diversas maneiras, sendo as principais possibilidades:
Modificar Estruturas

### `ADD`
Permite adicionar uma ou mais colunas a uma tabela existente, é útil quando novos tipos de informações precisam ser armazenados em registros existentes. É utilizado também para adicionar chaves e índices.
    Ex: `ALTER TABLE tabela ADD COLUMN nova_coluna TIPO_DE_DADO;`
### `DROP`
Remove uma ou mais colunas de uma tabela, essencial quando certos dados não são mais necessários. É utilizado também para remover chaves e índices.
    ```sql
    Ex: `ALTER TABLE tabela DROP COLUMN coluna;`
    ```
### `MODIFY`
Altera o tipo de dados, o tamanho ou outras propriedades de uma coluna existente, frequentemente usado para otimizar o armazenamento de dados ou corrigir estruturas inadequadas.
    ```sql
    Ex: ALTER TABLE tabela MODIFY COLUMN coluna NOVO_TIPO_DE_DADO;
    ```
### `RENAME`
Para mudar o nome de uma coluna, que é útil para corrigir erros de digitação ou realizar reestruturações no esquema de dados.
    ```sql
    Ex: ALTER TABLE tabela RENAME COLUMN coluna_atual TO nova_coluna;
    ```
`UPDATE`: utilizado para a atualização de registros, ou seja modificar valores em colunas de registros que já existem no banco. A sintaxe básica é:
    ```sql
    UPDATE FROM nome_tabela SET coluna = novo_valor WHERE condição;
    ```
### `DELETE`
É utilizado para remover registros de uma ou mais tabelas, seu uso pode ser diretamente influenciado por restrições definidas no esquema do banco de dados, particularmente as restrições de chave estrangeira. O delete permite remover registros específicos baseando-se em condições especificadas. A sintaxe básica é:
```sql
DELETE FROM nome_tabela WHERE condição;
```
- **Restrições de chave estrangeira** desempenham um papel fundamental para a integridade entre as tabelas em um banco de dados relacional. É uma regra aplicada a uma coluna ou conjunto de colunas que identifica a chave primária de outra tabela.
- Ao tentar deletar um registro o MySQL verifica as restrições e determina se a operação é permitida. O padrão é impedir a exclusão se o registro for referenciado por uma chave em outra tabela. Existem estratégias para lidar com esse cenário
    - RESTRICT: Impede a exclusão do registro na tabela pai se existirem registros relacionados na tabela filha. Esta é a configuração padrão.
    - SET NULL: Ao deletar um registro na tabela pai, os valores das chaves estrangeiras nos registros relacionados da tabela filha são definidos como `NULL`.
    - NO ACTION: Semelhante a `RESTRICT`, mas a verificação é adiada até o final da transação.
    - CASCADE: Ao deletar um registro na tabela pai, todos os registros relacionados na tabela filha também são deletados automaticamente.

> _É fundamental utilizar a cláusula where para evitar a remoção ou alteração acidental de dados além do pretendido. Caso não utilizar where ou omitir ela todos os registros da tabela serão deletados ou alterados._

`GROUP BY` (agrupamento): agrupa linhas que tem os mesmo valores em colunas específicas para que as funções de agregação possam ser aplicadas a cada grupo. Utilizado sempre que quiser um dado por alguma coisa (vendas por vendedor).

- `Ex: SELECT coluna, COUNT(*) FROM tabela GROUP BY coluna;`
  `ORDER BY` (ordenação): define a ordem em que os registros serão exibidos no resultado da query.
- ASC: ordena de forma ascendente (crescente), é o comportamento padrão do MySQL.
- DESC: ordena de forma descendente (decrescente).

`LIMIT`: especifica o número máximo de registros que a coluna deve retornar, útil para tabelas grandes ou para listar os Top X de um ranking após uma ordenação.
- `Ex: SELECT * FROM tabela ORDER BY coluna DESC LIMIT 10;`

### BOAS PRÁTICAS
- utilizar comando SQL em maiúsculo e nome de tabelas e colunas em minúsculo para conseguir identificar facilmente.
  Ordem para executar queries
    1. SELECT
    2. FROM
    3. JOIN
    4. WHERE
    5. GROUP BY
    6. ORDER BY
    7. LIMIT
### Modelagem de Banco
Para ter acesso ao ER basta seguir o caminho no workbench.
`database > reverse engineer > select schema`
## **Stored Procedure**
São blocos de código SQL que podem executar várias instruções, aceitar parâmetros de entrada e saída, e não precisam retornar um valor. Eles são usados para executar ações complexas no banco de dados, como inserções, atualizações, deleções e operações lógicas.
### Estrutura Base
O nome de uma stored procedure (sp) deve ter apenas letras, números, $ e \_. Não pode ultrapassar 64 caracteres.
- seu nome deve ser único dentro do banco.
- o nome da sp é case-sensitive (sensível a letras minúsculas e maiúsculas)
  O comando que deve constar dentro de uma procedure é
```sql
DELIMITER $$
CREATE PROCEDURE 'nome_procedure_'(parâmetros)
    BEGIN
        SELECT '';
    END $$
DELIMITER;
```
Os parâmetros são opcionais e caso não sejam necessários, devem permanecer apenas os parênteses vazios na declaração da procedure.

#### CALL 
Para chamar uma procedure, com esse comando também podemos passar conteúdo de variáveis para o banco e a procedure irá executar conforme a estrutura dela.
- Ex: `CALL nome_procedure;` 
Caso tenha parâmetros para inserir, deve passar por dentro de () utilizando '' se for string, cada conteúdo deve ser separado por vírgula.

### Declarando variáveis
#### DECLARE
Responsável por indicar que uma variável local será declarada com o nome, o tipo de dado e a palavra default que é opcional, é usada quando se deseja definir um valor inicial para a variável. Elas podem ser declaradas e empregadas para tarefas específicas, como armazenar valores temporários, manipular dados e controlar a lógica de execução.
- `DECLARE <nome da variavel> <tipo> DEFAULT <valor inicial>;`
* Passar o valor default é opcional.
Exemplo onde utilizamos:
```sql
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva`()
BEGIN
    DECLARE vReserva VARCHAR(10) DEFAULT 10001;
    DECLARE vCliente VARCHAR(10) DEFAULT 1002;
    DECLARE vHospedagem VARCHAR(10) DEFAULT 8635;
    DECLARE vDataInicio DATE DEFAULT '2023-03-01';
    DECLARE vDataFinal DATE DEFAULT '2023-03-05';
    DECLARE VPrecoTotal DECIMAL (10,2) DEFAULT 550.23;
    SELECT vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal;
END$$
DELIMITER ;
```
A declaração de variáveis deve ser feita logo no início do corpo da procedure.
_Variáveis declaradas com DECLARE dentro de um BEGIN...END só existem ali._
#### Variáveis de sessão
São definidas e acessadas utilizando o prefixo @. Não requerem uma declaração explícita com DECLARE e existem durante a sessão do usuário. Exemplo de sintaxe:

```sql
SET @nome_da_variavel = valor;
-- ou
SELECT @nome_da_variavel := valor;
```
São úteis quando você precisa manter informações entre chamadas de funções ou procedimentos, ou quando os dados precisam ser acessados por várias partes da aplicação durante a mesma sessão de conexão ao banco de dados.

#### Procedures com parâmetros
Para que uma procedure receba parâmetros, é necessários seguir a sintaxe:

**(nome TIPO, nome TIPO)**

Exemplo onde utilizamos:

```sql
CREATE DEFINER=`root`@`localhost` PROCEDURE `novaReserva3`
(vReserva VARCHAR(10),vCliente VARCHAR(10),
vHospedagem VARCHAR(10),vDataInicio DATE, vDataFinal DATE,
 vPrecoTotal DECIMAL (10,2))
BEGIN
    INSERT INTO reservas VALUES
    (vReserva, vCliente, vHospedagem, vDataInicio,
    vDataFinal, vPrecoTotal);
END$$
DELIMITER ;
```
##### Parâmetros como referência
Os parâmetros podem ser definidos com três modos diferentes que determinam como eles interagem com o programa chamado. Exemplo de sintaxe básico:

**(MODO nome TIPO, MODO nome TIPO)**

Os modos disponíveis são:
- `IN`: entrada é o modo padrão, que passa um valor para a procedure. Ideal para filtros com where, cálculos e inserção de dados. Caso não seja definido o modo, assume como IN.
- `OUT`: Saída é o modo em que retorna um valor de dentro da procedure para o programa chamador. O procedimento modifica a variável passada e esse valor modificado fica disponível. Ideal para retornar dados calculados ou ID de novos registros.
- `INOUT`: é uma combinação dos dois onde recebe um valor, permite modificar dentro da procedure e retorna o valor modificado. Ideal para contadores onde o valor original é necessário antes de ser alterado.

### Excluindo procedures
Para excluir uma procedure é necessário utilizar uma das opções disponíveis para isso.
- DROP PROCEDURE nome_procedure;
- DROP PROCEDURE IF EXISTS nome_procedure;

Ambos os comandos excluem uma stored procedure que tenha sido criada anteriormente.
### Atribuindo valores a variáveis
#### SET
Utilizado para atribuir valores a variáveis locais, variáveis de sessão ou variáveis de usuários. É essencial para manipular dados temporários, realizar cálculos ou armazenar resultados de consultas (SELECT INTO) para usar na lógica da procedure.
- `SET nome_da_variavel = valor;`

Também é possível utilizar para atualizar o valor de uma variável existente.
- `SET variavel = variavel + 1;`
#### SELECT INTO
Para um procedimento onde é necessário criar uma nova tabela e popular ela com dados existentes no banco. Por exemplo:
- `SELECT cliente_id INTO vCliente FROM clientes WHERE nome = vClienteNome;`

Neste caso estamos selecionando a coluna cliente_id da tabela clientes e inserindo na tabela criada para essa procedure onde o nome for igual a outra variável definida nessa procedure.


**Diferença entre SET e SELECT INTO**
- SET: Melhor para atribuir valores literais (números, strings, datas) ou resultados de expressões simples (ex: SET x = 10;).
- SELECT ... INTO: Necessário quando o valor da variável vem de uma tabela (ex: SELECT col INTO var FROM tab;).

Exemplo onde utilizamos as duas cláusulas:
```sql
BEGIN
    DECLARE vCliente VARCHAR(10);
    DECLARE vDias INT DEFAULT 0;
    DECLARE vPrecoTotal DECIMAL(10,2);


    SET vDias = (SELECT DATEDIFF (vDataFinal, vDataInicio));
    SET vPrecoTotal = vDias * vPrecoUnitario;
END$$
```
### Estruturas condicionais
#### IF-THEN-ELSE
É uma instrução de controle de fluxo que avalia uma expressão e executa um bloco de código específico. Sendo a estrutura básica:

```sql
IF <condição> THEN
    -- comandos
ELSE
    -- comandos
END IF;
```
*   É necessário que cada if termine com END IF;
Exemplo onde utilizamos:
```sql
    IF vNumCliente > 1 THEN
        SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
        SELECT vMensagem;
    ELSE
        SET vMensagem = 'Reserva incluida na base de dados com sucesso.';
        SELECT vMensagem;
    END IF;
```
#### IF-ELSEIF
É uma estrutura if else porém utilizado quando há múltiplas condições em cascata.
Exemplo onde utilizamos:
```sql
    IF vNumCliente > 1 THEN
        SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
        SELECT vMensagem;
    ELSEIF vNumCliente = 0 THEN
        SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva porque não existe.';
        SELECT vMensagem;
    ELSE
        SET vMensagem = 'Reserva incluída na base de dados com sucesso.';
        SELECT vMensagem;
    END IF;
```
#### CASE
Ideal para quando se quer comparar uma única variável com vários valores específicos. Fica mais limpo do que vários IFs. Estrutura básica:
```sql
CASE variável
    WHEN <condição> THEN
    WHEN <condição2> THEN
    ELSE
END CASE;
```
Exemplo onde utilizamos:
```sql
CASE vNumCliente
    WHEN 0 THEN
        SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva porque não existe.';
        SELECT vMensagem;
    WHEN 1 THEN
        SET vMensagem = 'Reserva incluída na base de dados com sucesso.';
        SELECT vMensagem;
    ELSE
        SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
        SELECT vMensagem;
END CASE;
```
#### CASE CONDITIONAL
Essa estrutura é mais flexível, pois ao invés de testar uma variável fixa é possível colocar expressões lógicas em cada WHEN.
Exemplo onde utilizamos:
```sql
CASE
    WHEN vNumCliente = 0 THEN
        SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva porque não existe.';
        SELECT vMensagem;
    WHEN vNumCliente = 1 THEN
        SET vMensagem = 'Reserva incluída na base de dados com sucesso.';
        SELECT vMensagem;
    WHEN vNumCliente > 1 THEN
        SET vMensagem = 'Este cliente não pode ser usado para incluir a reserva pelo nome';
        SELECT vMensagem;
END CASE;
```
**Terminação:** Dentro de Procedures, sempre termina com END IF; ou END CASE; (com ponto e vírgula).
### Estrutura de repetição
WHILE é a estrutura utilizada para repetir eventos ou blocos de comando enquanto uma condição for verdadeira. Sua sintaxe básica é a seguinte:
```sql
WHILE <condição> DO
    -- comandos
END WHILE;
```
Exemplo onde utilizamos:
```sql
WHILE vContador < vDias DO
    SET vDiaSemana = (SELECT DAYOFWEEK(STR_TO_DATE(vDataFinal, '%Y-%m-%d'))); -- contador de dia da semana
    IF (vDiaSemana <> 7 AND vDiaSemana <> 1) THEN -- sabado e domingo não conta diaria
        SET vContador = vContador + 1;
    END IF;
    SET vDataFInal = (SELECT vDataFinal + INTERVAL 1 DAY);
END WHILE;
```
### Cursor
É uma estrutura que permite uma interatividade linha a linha através de uma determinada ordem.
### Expressões úteis
- Para demonstrar uma maneira de calcular automaticamente o próximo ID para um novo aluguel. Esta expressão é especialmente útil quando não se pode ou não se quer usar o auto_increment.
    *   `SELECT CAST(MAX(CAST(reserva_id AS UNSIGNED)) + 1 AS CHAR) INTO vReserva FROM reservas;`

## **Funções**
As funções nativas do SQL oferecem um conjunto de ferramentas para realizar uma ampla gama de operações de manipulação de dados, desde transformações simples até cálculos complexos e análises de dados. Abrangem diversas categorias, incluindo manipulação de strings, operações numéricas, tratamento de data e hora, além de funções de agregações.

### Estrutura base
```sql
USE `db_nome`;
DROP FUNCTION IF EXISTS `nome_funcao`;
DELIMITER $$
CREATE FUNCTION nome_funcao()
    BEGIN
        RETURN
    END$$
DELIMITER ;
```

### Funções de Manipulação de Texto
*   CONCAT (): Facilita a junção de duas ou mais strings, é útil para construir saídas de texto dinâmicas juntando informações. Exemplo de sintaxe e onde utilizamos:
    *   `SELECT CONCAT(nome, ', O email é: ' ,contato) FROM clientes;`
*   UPPER e LOWER: Permite a padronização de capitalização de strings, essencial para comparações case-insensitive. Exemplo de sintaxe e onde utilizamos:
    *   `SELECT UPPER(cidade) FROM enderecos;`
*   INSTR (In-String): É usada para encontrar a posição numérica de um caractere ou palavra dentro de um texto. Sintaxe básica:
    *   `INSTR(string_total, sub_string);`
*   Trim (Limpeza de Espaços): Essa função remove espaços em branco ou outros caracteres indesejados do início e/ou fim de uma cadeia de texto. Sintaxe básica:
    *   `SELECT TRIM(' texto ');`

### Funções de Data e Hora
*   NOW: Esta função fornece o momento atual, essencial para registrar timestamps de eventos. Exemplo de Sintaxe:
    *   `SELECT NOW() AS dataAtual;`
*   DATEDIFF: Esta função calcula a diferença entre duas datas, importante para cálculos de períodos. Exemplo de sintaxe:
    *   `SELECT DATEDIFF(data_fim, data_inicio) AS totalDias FROM reservas;`

### Funções de Agregações
Realizam cálculos em conjuntos de valores e retornam um único valor resumido.
*   COUNT: Esta função conta o número de linhas de uma tabela, essencial para análises quantitativas. Exemplo de sintaxe:
    *   `SELECT COUNT(*) FROM reservas as TotalReservas;`
*   SUM: Esta função calcula a soma total de uma coluna numérica, fundamental para relatórios. Exemplo de sintaxe:
    *   `SELECT SUM(preco_total) AS valorTotal FROM reservas;`
*   AVG: Esta função calcula a média de todos os dados de uma coluna numérica. Exemplo de sintaxe:
    *   `SELECT AVG(nota) AS media FROM avaliacoes;`
*   MAX e MIN: Estas funções analisam os dados e retornam os maiores e/ou menores valores. Exemplo de sintaxe:
    *    `SELECT MAX(preco_total) AS maiorValor, MIN(preco_total) AS menorValor FROM avaliacoes;`
### Funções Numéricas
*   ROUND: Essa função arredonda o valor dos nossos cálculos, é preciso passar a quantidade de casas decimais que ela deve verificar. Exemplo de sintaxe:
    *   `SELECT ROUND(AVG(nota), 2) AS media FROM avaliacoes;`
*   TRUNCATE: Essa função corta as casas decimais dos nossos cálculos, sem arredonda. Também é preciso passar a quantidade de casas decimais que ela deve verificar. Exemplo de sintaxe:
    *   `SELECT TRUNCATE(AVG(nota), 2) AS media FROM avaliacoes;`
*   ABS: Essa função retorna o valor absoluto de um número. Exemplo de sintaxe:
    *   `SELECT ABS(-123);`
*   CEILING/CELL: Essa função arredonda um número para cima, para o menor inteiro maior ou igual ao número Exemplo de sintaxe:
    *   `SELECT CEILING(123.45);`
*   FLOOR: Essa função arredonda um número para baixo, para o maior inteiro menor ou igual ao número.Exemplo de sintaxe:
    *   `SELECT FLOOR(123.45);`
*   MOD: Essa função retorna o resto da divisão de um número por outro.Exemplo de sintaxe:
    *   `SELECT MOD(10, 3);`
*   POW/POWER: Essa função retorna o valor de um número elevado a uma potência especificada. Exemplo de sintaxe:
    *   `SELECT POW(2, 3);`
*   SQRT: Essa função retorna a raiz quadrada de um número positivo. Exemplo de sintaxe:
    *   `SELECT SQRT(16);`
*   RAND: Essa função gera um número aleatório entre 0 e 1. Exemplo de sintaxe:
    *   `SELECT RAND();`
*   SIGN: Essa função retorna o sinal de um número (-1 para negativos, 0 para zero, 1 para positivos) Exemplo de sintaxe:
    *   `SELECT SIGN(-123);`

### LIKE
É usado em uma cláusula WHERE para buscar um padrão específico nos dados de texto em uma coluna. 
Existem dois sinais frequentemente usado em conjunto com o LIKE: 
*   Sinal de porcentagem `%`, representa zero, um ou vários caracteres
*   Sinal de underline `_`, representa um único caractere.
Exemplo de utilização: para listar somente clientes que tenham o sobrenome Silva. 
```SELECT nome, contato
FROM clientes
WHERE nome LIKE '%Silva';
```

### Funções Condicionais e de Conversão
*   **Condicionais**: Como CASE, COALESCE(), que permitem a execução de lógica condicional dentro de consultas SQL
*   **Conversão**: Como CAST() e CONVERT(), usadas para converter dados de um tipo para outro.

**Diferença entre SET e SELECT INTO em funções**
- SELECT INTO é mais adequado quando você precisa recuperar vários valores de uma consulta e atribuí-los a múltiplas variáveis simultaneamente.

- SET com subconsulta é ideal para situações onde você está atribuindo um único valor a uma variável. É uma abordagem mais direta e legível para atribuições simples.

No contexto de funções, o uso do SELECT INTO é limitado, pois funções no MySQL não permitem instruções que retornem um conjunto de resultados diretamente.
O SET é versátil e pode ser usado tanto em funções quanto em procedimentos para atribuir valores simples.

## Procedures X Funções
**Use procedure quando:**
- necessário executar várias instruções sql como parte de uma operação lógica complexa.
- a operação envolve modificar o estado do banco de dados ou manipular vários conjuntos de dados.
- Deseja controlar transações, rolar para trás em caso de falha e gerenciar erros.

**Use funções quando:**
- precisa de uma operação reutilizável que calcule e retorne um valor que será usado em várias consultas.
- a tarefa é focada na transformação de dados sem necessidade de alterar o estado no banco de dados.
- deseja simplificar suas consultas incorporando lógica que seria repetida em várias partes do aplicativo.

Ambas são ferramentas poderosas para o desenvolvimento de aplicações de banco de dados, a escolha entre uma ou outra deve ser guiada pela necessidade específica da tarefa, considerando fatores de desempenho, reusabilidade, complexidade e integração com consultas.

### Views
São tabelas virtuais baseadas no resultado de uma consulta, ela contém linhas e colunas, assim como uma tabela real, mas os dados que ela contém são pré-definidos por uma consulta. Sintaxe básica:
```sql
CREATE VIEW nome_da_view AS
SELECT coluna1, coluna2, ...
FROM tabela
WHERE condição;
```
Quando usar:
*   quando deseja simplificar consultas repetitivas ou complexas;
*   para restringir o acesso a determinados dados, permitindo aos usuários apenas dados específicos.
*   para centralizar e reutilizar lógica de negócios, por ex, se várias consultas precisam calcular um total de vendas de uma maneira específica, essa lógica pode ser encapsulada em uma view.

## SubConsultas
É uma consulta que é incorporada dentro de outra consulta e retorna um único valor ou uma tabela inteira. Podemos inserir uma subconsulta em cláusulas como WHERE, FROM ou SELECT.: Exemplo de onde utilizamos:
```sql
SELECT
    (SELECT COUNT(*) FROM reservas) as reservas,
    (SELECT COUNT(*) FROM avaliacoes) as avaliações,
    (SELECT COUNT(*) FROM clientes) as clientes,
    (SELECT COUNT(*) FROM enderecos) as enderecos,
    (SELECT COUNT(*) FROM hospedagens) as hospedagens,
    (SELECT COUNT(*) FROM proprietarios) as proprietarios;
```
Que foi executada para contar o número total de registros de cada tabela especificada na consulta.
*   São uma maneira eficaz de incluir resultados agregados ou valores específicos de uma tabela em uma consulta principal, fornecendo uma maneira conveniente de realizar operações de contagem ou agregação em conjunto com as outras operações,

### Tipos de SubQueries
#### Subquerie Scalar
É quando uma subconsulta retorna um unico valor ou exatamente uma linha e exatamente uma coluna, é frequentemente usado na cláusula WHERE para filtrar os resultados da consulta principal. São usadas com os operadores =, <, >, <=, >=, !=. Ex: para ver apenas as avaliações em que a nota da hospedagem foi maior que a média de notas. 
``` sql
SELECT * FROM avaliacoes 
WHERE nota > (SELECT AVG(nota) FROM avaliacoes);
```

As subconsultas escalares também podem ser usadas na declaração SELECT da consulta principal. Ex: para ver o preço médio de todas as reservas ao lado do preço de cada hospedagem. 
```sql
SELECT hospedagem_id, preco_total,
(SELECT AVG(preco_total) FROM reservas) AS mediaPreco 
FROM reservas;
```

#### Subquerie de Múltiplas Linhas/Colunas
É quando a subconsulta retorna mais de uma linha ou coluna. Que são frequentemente incluídas na cláusula WHERE. Neste caso elas são normalmente usadas com operadores IN, NOT IN, ANY, ALL, EXISTS ou NOT EXISTS. Ex: para ver hospedagens onde o endereço seja no estado de SC.
```sql
SELECT * FROM hospedagens 
WHERE endereco_id IN (
    SELECT endereco_id 
    FROM enderecos 
    WHERE estado = 'SC');
```

#### Subquerie Correlacionadas
É quando a consulta interna se baseia em informações obtidas da consulta externa. As subconsultas correlatas são comumente usadas nas instruções SELECT, WHERE e FROM.
Ex: para calcular o número de hospedagens em cada cidade e seu estado.
```sql
SELECT cidade, estado, (SELECT COUNT(*)
FROM hospedagens h 
WHERE e.endereco_id = h.endereco_id) total_hospedagens
FROM enderecos e;
```
Nesse exemplo a consulta interna depende da consulta externa, pois informamos o id somente na consulta interna, então não é possível executar a consulta interna como uma consulta independente. 
*   Este mesmo exemplo de mostrar a quantidade de hospedagens em cada cidade poderia utilizar um JOIN que normalmente realizam as consultas mais rápido.
   ```sql
    SELECT e.cidade, e.estado, count(h.hospedagem_id) AS total_hospedagem
    FROM enderecos e
    JOIN hospedagens h
    ON e.endereco_id = h.endereco_id
    GROUP BY e.cidade, e.estado; 
```

Também pode ser usado na declaração WHERE e FROM. O join também é possível ser utilizado dentro de subqueries relacionadas.

Ex: relatório de reservas dentro do ano de 2022, valor medio gasto, total de reservas realizadas e valor total de reservas em hospedagens ativas.
```sql
SELECT AVG(preco_total) AS media_preco, SUM(preco_total) AS total_reservas, COUNT(preco_total) AS qnt_reservas
FROM (SELECT 
	r.reserva_id,
    r.preco_total, 
    r.data_inicio, 
    h.hospedagem_id,
    h.ativo 
FROM reservas AS r
INNER JOIN hospedagens h
ON r.hospedagem_id = h.hospedagem_id
WHERE h.ativo = 1
AND r.data_inicio BETWEEN '2022-01-01' AND '2022-12-31'
) as relatorio_hospedagens;
```