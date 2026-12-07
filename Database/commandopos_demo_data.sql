-- 1. Add additional roles & employees
INSERT INTO `roles` (`id`, `role_name`) VALUES
(2, 'Bartender'),
(3, 'Line Cook'),
(4, 'Shift Manager');

INSERT INTO `employees` (`id`, `firstname`, `lastname`, `role_id`) VALUES
(5, 'Marcus', 'Vance', 2),
(6, 'Elena', 'Rojas', 3),
(7, 'David', 'Kim', 4);

-- 2. Add discounts
INSERT INTO `discounts` (`id`, `description`, `amount`, `conditions`) VALUES
(1, 'Happy Hour Appetizer', 4.00, 'Valid 3 PM - 6 PM on Starters'),
(2, 'Manager Comp', 10.00, 'Requires Shift Manager approval');

-- 3. Add customers & update table statuses
INSERT INTO `customers` (`id`, `firstname`, `lastname`, `phone`, `email`, `running_total`) VALUES
(2, 'Sarah', 'Jenkins', '805-555-0192', 's.jenkins@example.com', 34.47),
(3, 'Michael', 'Torres', '805-555-0148', 'mtorres@example.com', 0.00);

UPDATE `tables` SET `status` = 'available' WHERE `id` IN (3, 4);

-- 4. Assign server to Order #1 and add active/closed orders
UPDATE `orders` SET `server_id` = 1 WHERE `id` = 1;

INSERT INTO `orders` (`id`, `customer_id`, `table_id`, `total`, `tax`, `discount_id`, `order_time`, `server_id`, `order_status`, `delivery_type`) VALUES
(2, 2, 2, 31.97, 2.50, 1, NOW(), 2, 'kitchen', 'sit down'),
(3, 3, 3, 24.98, 2.13, NULL, NOW(), 3, 'closed', 'sit down'),
(4, NULL, NULL, 18.99, 1.38, NULL, NOW(), 4, 'ready', 'takeout');

-- 5. Add order items & extras
INSERT INTO `order_items` (`id`, `order_id`, `menu_item_id`, `quantity`, `subtotal`) VALUES
(3, 2, 6, 1, 18.99),  -- BBQ Ribs
(4, 2, 12, 1, 8.99),  -- Margarita
(5, 2, 1, 1, 3.99),   -- Happy Hour Nachos
(6, 3, 10, 1, 13.49), -- Smoky Grilled Burger
(7, 3, 13, 2, 11.98), -- 2x Draft Beer
(8, 4, 6, 1, 18.99);  -- Takeout BBQ Ribs

INSERT INTO `order_extras` (`id`, `order_item_id`, `extra_name`, `extra_price`) VALUES
(2, 6, 'Bacon & Cheddar', 2.50),
(3, 3, 'Extra BBQ Sauce', 0.75);

-- 6. Add payments, split checks, and a refund
INSERT INTO `payments` (`id`, `order_id`, `payment_method`, `total_cash`, `total_tax`, `total_tender`, `running_total`, `payment_time`, `gratuity`, `total_discounts`, `daily_cash`) VALUES
(11, 2, 'Card', 0.00, 2.50, 34.47, 34.47, NOW(), 6.50, 4.00, 48.60),
(12, 3, 'Card', 0.00, 2.13, 27.11, 27.11, NOW(), 5.00, 0.00, 48.60);

INSERT INTO `ticket_splits` (`id`, `order_id`, `split_amount`, `payment_method`) VALUES
(1, 3, 13.55, 'Cash'),
(2, 3, 13.56, 'Card');

INSERT INTO `refunds` (`id`, `order_id`, `amount`, `refund_reason`, `refund_time`) VALUES
(1, 3, 5.99, 'Flat draft beer comped by manager', NOW());

-- 7. Populate inventory, recipes, and vendor orders
INSERT INTO `vendors` (`id`, `name`, `contact_info`) VALUES
(2, 'Pacific Produce Co.', 'orders@https://example.com'),
(3, 'Valley Beverage Distributors', 'sales@https://example.com');

INSERT INTO `vendor_orders` (`id`, `vendor_id`, `amount`, `order_date`) VALUES
(1, 1, 480.00, '2025-05-01'),
(2, 2, 215.50, '2025-05-05'),
(3, 3, 640.00, '2025-05-10');

INSERT INTO `provisions` (`id`, `vendor_id`, `provision_name`, `total_units`, `total_cost`, `provision_date`) VALUES
(2, 2, 'Fresh Avocados (Case)', 48, 72.00, '2025-05-14'),
(3, 3, 'House Tequila (Liter)', 12, 240.00, '2025-05-14');

INSERT INTO `ingredients` (`id`, `name`, `provision_id`, `unit_cost`) VALUES
(2, 'Avocado', 2, 1.5000),
(3, 'Tequila (2oz pour)', 3, 1.2500);

INSERT INTO `menu_item_ingredients` (`id`, `menu_item_id`, `ingredient_id`, `quantity_used`) VALUES
(1, 6, 1, 1.00),  -- BBQ Ribs uses 1 Rib rack portion
(2, 1, 2, 0.50),  -- Nachos uses 0.5 Avocado
(3, 12, 3, 1.00); -- Margarita uses 1 Tequila pour

-- Update menu item costs so menuitemswithprofitmarginview populates
UPDATE `menu_items` SET `cost` = 4.50 WHERE `id` = 6;
UPDATE `menu_items` SET `cost` = 1.85 WHERE `id` = 1;
UPDATE `menu_items` SET `cost` = 1.60 WHERE `id` = 12;

-- 8. Add timekeeping records
INSERT INTO `timekeeping` (`id`, `employee_id`, `clock_in`, `clock_out`, `payroll_summary_id`) VALUES
(2, 2, '2025-04-09 15:00:00', '2025-04-09 23:00:00', NULL),
(3, 3, '2025-04-10 11:00:00', '2025-04-10 19:30:00', NULL);