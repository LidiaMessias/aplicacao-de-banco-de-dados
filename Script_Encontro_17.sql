USE DB_T05429_PEDRO_KLEIZ;

-- 1. Performance de Vendas por Categoria - Liste as categorias de performance que atingiram uma média de vendas superior a 5.000.
SELECT p.level_name, AVG(s.amount) AS media_vendas
FROM NEQ_SALES s
JOIN NEQ_PERFORMANCE_LEVELS p
ON s.amount BETWEEN p.min_value AND p.max_value
GROUP BY p.level_name
HAVING AVG(s.amount) > 1000;

-- 2. Identifique faixas salariais que possuam mais de 5 funcionários alocados.
SELECT g.grade, COUNT(e.id) AS total_funcionarios
FROM NEQ_EMPLOYEES e
JOIN NEQ_SALARY_GRADES g
ON e.salary BETWEEN g.min_salary AND g.max_salary
GROUP BY g.grade
HAVING COUNT(e.id) > 5;

-- 3. Liste as classificações de risco onde o somatório total dos scores de crédito dos clientes seja maior que 15.000.
SELECT r.level_name, SUM(c.score) AS total_score
FROM NEQ_CLIENTS c
JOIN NEQ_CREDIT_RISKS r
ON c.score BETWEEN r.min_value AND r.max_value
GROUP BY r.level_name
HAVING SUM(c.score) > 1000;


-- 4. Liste o nome de cada produto e sua categoria de preço (Barato, Médio, Caro). - NEQ_PRODUCTS, NEQ_PRICE_RANGES.
SELECT p.name, r.category AS price_category
FROM NEQ_PRODUCTS p
JOIN NEQ_PRICE_RANGES r
ON p.price BETWEEN r.min_price AND r.max_price;

-- 5. Exiba o nome do cliente e o nível de fidelidade baseado no total de pontos acumulados. - NEQ_CUSTOMERS, NEQ_LOYALTY_LEVELS.
SELECT c.name, f.level AS loyalty_level
FROM NEQ_CUSTOMERS c
JOIN NEQ_LOYALTY_LEVELS f
ON c.points BETWEEN f.min_points AND f.max_points;

-- 6. Mostre o status de segurança de cada item do inventário com base na quantidade atual. NEQ_INVENTORY, NEQ_STOCK_STATUS.
SELECT i.id, i.quantity AS actual_quantity, s.status AS security_status
FROM NEQ_STOCK_STATUS s
JOIN NEQ_INVENTORY i
ON i.quantity BETWEEN s.min_qty AND s.max_qty;

-- 7. Classifique os usuários em grupos geracionais (Jovem, Adulto, Sênior) de acordo com a idade. - NEQ_USERS, NEQ_AGE_GROUPS.
SELECT u.name, a.group_name AS generational_group
FROM NEQ_USERS u
JOIN NEQ_AGE_GROUPS a
ON u.age BETWEEN a.min_age AND a.max_age
ORDER BY a.group_name;

-- 8. Relacione cada encomenda ao seu tipo de frete baseado no peso total em kg. - NEQ_PACKAGES, NEQ_SHIPPING_TYPES.
SELECT p.id AS package, p.weight, s.shipping_type
FROM NEQ_PACKAGES p
JOIN NEQ_SHIPPING_TYPES s
ON p.weight BETWEEN s.min_weight AND max_weight;

-- 9. Converta as notas numéricas dos alunos em conceitos alfabéticos (A, B, C, D, F). - NEQ_STUDENTS, NEQ_GRADE_SCALES.
SELECT st.name, sc.grade AS score
FROM NEQ_STUDENTS st
JOIN NEQ_GRADE_SCALES sc
ON st.score BETWEEN sc.min_score AND sc.max_score
ORDER BY sc.grade;

-- 10. Liste os sensores que estão operando em temperaturas consideradas "Críticas". - NEQ_SENSORS, NEQ_THERMAL_ALERTS.
SELECT * FROM NEQ_THERMAL_ALERTS;
SELECT * FROM NEQ_SENSORS;

SELECT s.id AS sensor, ta.alert_name
FROM NEQ_SENSORS s
JOIN NEQ_THERMAL_ALERTS ta
ON s.temperature BETWEEN ta.min_temp AND ta.max_temp
WHERE ta.alert_name = 'Crítico';

-- 11. Exiba o ID do pedido e o percentual de desconto aplicado com base no valor total da compra. - NEQ_ORDERS, NEQ_DISCOUNT_RULES.
SELECT o.id, d.discount_percent
FROM NEQ_ORDERS o
JOIN NEQ_DISCOUNT_RULES d
ON o.total_value BETWEEN d.min_value AND d.max_value;

-- 12. Classifique os funcionários em níveis de senioridade baseando-se nos meses de experiência. - NEQ_STAFF, NEQ_SENIORITY_LEVELS.
SELECT s.name, sl.level AS seniority_level
FROM NEQ_STAFF s
JOIN NEQ_SENIORITY_LEVELS sl
ON s.months_exp BETWEEN sl.min_months AND sl.max_months
ORDER BY seniority_level;

-- 13. Atribua um selo de eficiência (A, B, C) para máquinas baseado no consumo em Watts. - NEQ_MACHINES, NEQ_ENERGY_RATINGS.
SELECT m.id AS machine_id, e.rating AS energy_rating
FROM NEQ_MACHINES m 
JOIN NEQ_ENERGY_RATINGS e
ON m.consumption BETWEEN e.min_watts AND e.max_watts;

-- 14. Identifique pedidos cujo tempo de entrega (em dias) superou o limite da categoria "Entrega Padrão". - NEQ_DELIVERIES, NEQ_SERVICE_LIMITS.
SELECT * FROM NEQ_SERVICE_LIMITS;
SELECT * FROM NEQ_DELIVERIES;

SELECT d.id AS delivery_id, d.delivery_days, sl.service_type, sl.max_days
FROM NEQ_DELIVERIES d 
JOIN NEQ_SERVICE_LIMITS sl
ON d.delivery_days > sl.max_days
WHERE sl.service_type = 'Padrão';

-- 15. Liste vendedores que atingiram metas de faturamento que dão direito a bônus acima de 10%. - NEQ_SALESPERSONS, NEQ_BONUS_TIERS.



