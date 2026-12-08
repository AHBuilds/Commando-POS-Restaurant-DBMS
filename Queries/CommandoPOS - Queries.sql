use commandopos;

-- 1
CREATE OR REPLACE VIEW FetchMenuByCategoryView AS
SELECT category, name AS item_name, price, price_halfoff, price_free
FROM menu_items
ORDER BY category, name;

-- 2
CREATE OR REPLACE VIEW FullOrderDetailsView AS
SELECT o.id AS order_id, c.firstname, c.lastname, mi.name AS item_name,
mi.category, oi.quantity, mi.price AS regular_price, mi.price_halfoff,
mi.price_free, oi.subtotal, o.order_time
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN menu_items mi ON oi.menu_item_id = mi.id;

-- 3
CREATE OR REPLACE VIEW OrderItemsByServiceTypeView AS
SELECT o.id AS order_id, mi.name AS item_name, mi.category AS service_type, oi.quantity
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN menu_items mi ON oi.menu_item_id = mi.id;

-- 4
CREATE OR REPLACE VIEW ThreePricesPerMenuItemView AS
SELECT 
id, name, category,
price AS price, price_halfoff, price_free
FROM menu_items;

-- 5
CREATE OR REPLACE VIEW ActiveTicketsByServerView AS
SELECT o.id AS order_id, e.firstname AS server_firstname, e.lastname AS server_lastname,
t.table_number, o.order_time, t.status AS table_status
FROM orders o
JOIN employees e ON o.server_id = e.id
JOIN tables t ON o.table_id = t.id
WHERE t.status = 'occupied';

-- 6
CREATE OR REPLACE VIEW ClosedTicketsTodayByServerView AS
SELECT o.id AS order_id, e.firstname AS server_firstname, e.lastname AS server_lastname,
t.table_number, o.order_time, t.status AS table_status
FROM orders o
JOIN employees e ON o.server_id = e.id
JOIN tables t ON o.table_id = t.id
WHERE t.status = 'available'
  AND DATE(o.order_time) = CURDATE();

-- 7
CREATE OR REPLACE VIEW TicketsByDeliveryTypeView AS
SELECT o.id AS order_id, o.delivery_type, o.order_time,
t.table_number, e.firstname AS server_firstname, e.lastname AS server_lastname
FROM orders o
LEFT JOIN tables t ON o.table_id = t.id
LEFT JOIN employees e ON o.server_id = e.id;

-- 8
CREATE OR REPLACE VIEW TotalSalesByDayView AS
SELECT 
    DATE(p.payment_time) AS day,
    SUM(p.total_tender) AS total_gross,
    SUM(p.total_tax) AS total_tax,
    SUM(p.gratuity) AS total_gratuity,
    SUM(p.total_discounts) AS total_discounts,
    IFNULL(SUM(r.amount), 0) AS total_refunds
FROM payments p
LEFT JOIN refunds r ON p.order_id = r.order_id AND DATE(p.payment_time) = DATE(r.refund_time)
GROUP BY DATE(p.payment_time);

-- 9
CREATE OR REPLACE VIEW TotalSalesByTenderPerDayView AS
SELECT 
    DATE(p.payment_time) AS day,
    p.payment_method,
    SUM(p.total_tender) AS total_sales,
    SUM(p.total_tax) AS total_tax,
    SUM(p.gratuity) AS total_gratuity,
    SUM(p.total_discounts) AS total_discounts
FROM payments p
GROUP BY DATE(p.payment_time), p.payment_method;

-- 10
CREATE OR REPLACE VIEW MenuItemOptionsView AS
SELECT DISTINCT
    mi.id AS menu_item_id,
    mi.name AS menu_item_name,
    oe.extra_name,
    oe.extra_price
FROM menu_items mi
JOIN order_items oi ON mi.id = oi.menu_item_id
JOIN order_extras oe ON oi.id = oe.order_item_id;

-- 11
CREATE OR REPLACE VIEW WeeklyEmployeeHoursView AS
SELECT 
    e.id AS employee_id,
    e.firstname,
    e.lastname,
    WEEK(t.clock_in, 1) AS week_number,  -- ISO week
    YEAR(t.clock_in) AS year,
    SUM(TIMESTAMPDIFF(SECOND, t.clock_in, t.clock_out) / 3600) AS total_hours
FROM timekeeping t
JOIN employees e ON t.employee_id = e.id
WHERE t.clock_out IS NOT NULL
GROUP BY e.id, year, week_number;

-- 12
CREATE OR REPLACE VIEW EmployeesByRoleView AS
SELECT 
    e.id AS employee_id,
    e.firstname,
    e.lastname,
    r.role_name
FROM employees e
JOIN roles r ON e.role_id = r.id
ORDER BY r.role_name, e.lastname;

-- 13
CREATE OR REPLACE VIEW TaxCalculationsView AS
SELECT 
    DATE(p.payment_time) AS payment_day,
    COUNT(p.id) AS number_of_payments,
    SUM(p.total_tax) AS total_tax_collected,
    ROUND(AVG(p.total_tax), 2) AS average_tax_per_payment
FROM payments p
GROUP BY DATE(p.payment_time);

-- 14
CREATE OR REPLACE VIEW GratuityCalculationsView AS
SELECT 
    DATE(p.payment_time) AS payment_day,
    COUNT(p.id) AS number_of_payments,
    SUM(p.gratuity) AS total_gratuity_collected,
    ROUND(AVG(p.gratuity), 2) AS average_gratuity_per_payment
FROM payments p
GROUP BY DATE(p.payment_time);

-- 15
CREATE OR REPLACE VIEW HourlyOrderStatsView AS
SELECT 
    DATE(o.order_time) AS order_day,
    HOUR(o.order_time) AS order_hour,
    COUNT(DISTINCT o.id) AS total_orders,
    ROUND(COUNT(oi.id) / COUNT(DISTINCT o.id), 2) AS avg_items_per_order
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
GROUP BY order_day, order_hour
ORDER BY order_day, order_hour;

-- 16
CREATE OR REPLACE VIEW VendorMonthlySpendingView AS
SELECT 
    v.id AS vendor_id,
    v.name AS vendor_name,
    YEAR(vo.order_date) AS purchase_year,
    MONTH(vo.order_date) AS purchase_month,
    SUM(vo.amount) AS total_spent
FROM vendor_orders vo
JOIN vendors v ON vo.vendor_id = v.id
GROUP BY v.id, purchase_year, purchase_month
ORDER BY vendor_name, purchase_year, purchase_month;

-- 17
DROP PROCEDURE IF EXISTS UpdateMenuItemCost;
DELIMITER //

CREATE PROCEDURE UpdateMenuItemCost(
    IN p_item_id INT,
    IN p_new_cost DECIMAL(10,2)
)
BEGIN
    UPDATE menu_items
    SET cost = p_new_cost
    WHERE id = p_item_id;
END //

DELIMITER ;
CALL UpdateMenuItemCost(3, 2.75);

-- 18
CREATE OR REPLACE VIEW MenuItemsWithProfitMarginView AS
SELECT 
    id AS menu_item_id,
    name AS item_name,
    price,
    cost,
    ROUND(((price - cost) / cost) * 100, 2) AS profit_margin_percent
FROM menu_items
WHERE cost > 0;

-- 19
CREATE OR REPLACE VIEW MenuItemIngredientsView AS
SELECT 
    mi.id AS menu_item_id,
    mi.name AS menu_item_name,
    ing.name AS ingredient_name,
    mii.quantity_used,
    ing.unit_cost,
    ROUND(mii.quantity_used * ing.unit_cost, 2) AS ingredient_cost
FROM menu_items mi
JOIN menu_item_ingredients mii ON mi.id = mii.menu_item_id
JOIN ingredients ing ON mii.ingredient_id = ing.id;

-- 20
CREATE OR REPLACE VIEW ProvisioningAllotmentsView AS
SELECT 
    p.id AS provision_id,
    p.provision_name,
    p.total_units,
    p.total_cost,
    ROUND(p.total_cost / p.total_units, 2) AS cost_per_unit,
    i.name AS ingredient_name,
    i.unit_cost,
    ROUND(p.total_units / (p.total_cost / i.unit_cost), 2) AS estimated_servings
FROM provisions p
JOIN ingredients i ON p.id = i.provision_id;
