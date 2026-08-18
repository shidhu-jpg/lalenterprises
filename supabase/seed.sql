-- ============================================================
-- Lal Enterprises — Demo Products
-- Run in Supabase Dashboard > SQL Editor AFTER schema.sql
-- ============================================================

INSERT INTO products (id, name, description, price, offer_price, offer_percentage, stock, pack_sizes, category, is_active) VALUES

-- Ketchup & Sauces
('b1000000-0000-0000-0000-000000000001',
 'Classic Tomato Ketchup',
 'Rich, tangy tomato ketchup made from vine-ripened tomatoes. No artificial colours. The perfect companion for fries, sandwiches, and snacks.',
 99, 79, 20, 45, ARRAY['200g','500g','1kg'], 'Ketchup & Sauces', true),

('b1000000-0000-0000-0000-000000000002',
 'Hot & Spicy Chilli Sauce',
 'A fiery blend of red chillies and garlic. Adds the perfect kick to noodles, momos, and rolls.',
 89, NULL, NULL, 30, ARRAY['200g','500g'], 'Ketchup & Sauces', true),

('b1000000-0000-0000-0000-000000000003',
 'Schezwan Sauce',
 'Bold, smoky and spicy Indo-Chinese sauce. Great as a dip or stir-fry base.',
 129, 99, 23, 20, ARRAY['200g'], 'Ketchup & Sauces', true),

-- Mayonnaise & Dips
('b1000000-0000-0000-0000-000000000004',
 'Eggless Mayonnaise',
 'Creamy, smooth eggless mayonnaise — perfect for sandwiches, wraps and salads.',
 109, 89, 18, 40, ARRAY['200g','500g','1kg'], 'Mayonnaise & Dips', true),

('b1000000-0000-0000-0000-000000000005',
 'Garlic Mayo Dip',
 'Classic mayonnaise infused with roasted garlic. A favourite with fries and burgers.',
 119, NULL, NULL, 25, ARRAY['200g','500g'], 'Mayonnaise & Dips', true),

('b1000000-0000-0000-0000-000000000006',
 'Cheesy Jalapeno Dip',
 'A creamy, cheesy dip with a hint of jalapeno heat. Perfect party companion.',
 139, 119, 14, 15, ARRAY['200g'], 'Mayonnaise & Dips', true),

-- Pickles & Chutneys
('b1000000-0000-0000-0000-000000000007',
 'Mango Pickle (Achaar)',
 'Traditional homestyle mango pickle in mustard oil, made with authentic spices.',
 149, NULL, NULL, 22, ARRAY['200g','400g','1kg'], 'Pickles & Chutneys', true),

('b1000000-0000-0000-0000-000000000008',
 'Mixed Vegetable Pickle',
 'A tangy, spicy medley of carrot, cauliflower, and lemon pickled to perfection.',
 139, 119, 14, 18, ARRAY['200g','400g'], 'Pickles & Chutneys', true),

-- Spices & Masala
('b1000000-0000-0000-0000-000000000009',
 'Garam Masala',
 'A fragrant blend of hand-roasted whole spices, ground fresh for authentic flavour.',
 79, NULL, NULL, 50, ARRAY['50g','100g','200g'], 'Spices & Masala', true),

('b1000000-0000-0000-0000-000000000010',
 'Chicken Masala',
 'Specially crafted spice mix for rich, restaurant-style chicken curry at home.',
 89, 75, 16, 35, ARRAY['50g','100g','200g'], 'Spices & Masala', true),

('b1000000-0000-0000-0000-000000000011',
 'Turmeric Powder (Haldi)',
 'Pure, unadulterated turmeric powder sourced directly from farms.',
 59, NULL, NULL, 60, ARRAY['100g','200g','500g'], 'Spices & Masala', true),

-- Snacks & Namkeen
('b1000000-0000-0000-0000-000000000012',
 'Classic Aloo Bhujia',
 'Crispy, spicy potato noodles — a household favourite tea-time snack.',
 49, NULL, NULL, 55, ARRAY['200g','500g'], 'Snacks & Namkeen', true),

('b1000000-0000-0000-0000-000000000013',
 'Masala Peanuts',
 'Crunchy peanuts coated in a spicy gram-flour masala. Great with evening chai.',
 69, 59, 14, 40, ARRAY['200g','500g'], 'Snacks & Namkeen', true),

-- Beverages
('b1000000-0000-0000-0000-000000000014',
 'Instant Masala Chai Premix',
 'Rich, aromatic tea premix — just add hot water for an instant cup of chai.',
 159, 139, 13, 28, ARRAY['200g','400g'], 'Beverages', true),

('b1000000-0000-0000-0000-000000000015',
 'Mango Fruit Drink',
 'Refreshing mango-flavoured fruit drink made with real fruit pulp.',
 40, NULL, NULL, 60, ARRAY['200ml','1L'], 'Beverages', true);


-- ============================================================
-- Product images (using picsum for demo — replace with real
-- uploads once your Supabase storage bucket is set up)
-- ============================================================

INSERT INTO product_images (product_id, image_url, is_primary, sort_order) VALUES
-- Classic Tomato Ketchup
('b1000000-0000-0000-0000-000000000001', 'https://picsum.photos/seed/lal-ketchup-1a/600/600', true,  0),
('b1000000-0000-0000-0000-000000000001', 'https://picsum.photos/seed/lal-ketchup-1b/600/600', false, 1),
-- Hot & Spicy Chilli Sauce
('b1000000-0000-0000-0000-000000000002', 'https://picsum.photos/seed/lal-chilli-2a/600/600', true,  0),
('b1000000-0000-0000-0000-000000000002', 'https://picsum.photos/seed/lal-chilli-2b/600/600', false, 1),
-- Schezwan Sauce
('b1000000-0000-0000-0000-000000000003', 'https://picsum.photos/seed/lal-schezwan-3a/600/600', true, 0),
-- Eggless Mayonnaise
('b1000000-0000-0000-0000-000000000004', 'https://picsum.photos/seed/lal-mayo-4a/600/600', true,  0),
('b1000000-0000-0000-0000-000000000004', 'https://picsum.photos/seed/lal-mayo-4b/600/600', false, 1),
-- Garlic Mayo Dip
('b1000000-0000-0000-0000-000000000005', 'https://picsum.photos/seed/lal-garlicmayo-5a/600/600', true, 0),
-- Cheesy Jalapeno Dip
('b1000000-0000-0000-0000-000000000006', 'https://picsum.photos/seed/lal-jalapeno-6a/600/600', true, 0),
-- Mango Pickle
('b1000000-0000-0000-0000-000000000007', 'https://picsum.photos/seed/lal-mangopickle-7a/600/600', true,  0),
('b1000000-0000-0000-0000-000000000007', 'https://picsum.photos/seed/lal-mangopickle-7b/600/600', false, 1),
-- Mixed Vegetable Pickle
('b1000000-0000-0000-0000-000000000008', 'https://picsum.photos/seed/lal-mixpickle-8a/600/600', true, 0),
-- Garam Masala
('b1000000-0000-0000-0000-000000000009', 'https://picsum.photos/seed/lal-garam-9a/600/600', true,  0),
('b1000000-0000-0000-0000-000000000009', 'https://picsum.photos/seed/lal-garam-9b/600/600', false, 1),
-- Chicken Masala
('b1000000-0000-0000-0000-000000000010', 'https://picsum.photos/seed/lal-chicken-10a/600/600', true, 0),
-- Turmeric Powder
('b1000000-0000-0000-0000-000000000011', 'https://picsum.photos/seed/lal-turmeric-11a/600/600', true, 0),
-- Classic Aloo Bhujia
('b1000000-0000-0000-0000-000000000012', 'https://picsum.photos/seed/lal-bhujia-12a/600/600', true,  0),
('b1000000-0000-0000-0000-000000000012', 'https://picsum.photos/seed/lal-bhujia-12b/600/600', false, 1),
-- Masala Peanuts
('b1000000-0000-0000-0000-000000000013', 'https://picsum.photos/seed/lal-peanuts-13a/600/600', true, 0),
-- Instant Masala Chai Premix
('b1000000-0000-0000-0000-000000000014', 'https://picsum.photos/seed/lal-chai-14a/600/600', true,  0),
('b1000000-0000-0000-0000-000000000014', 'https://picsum.photos/seed/lal-chai-14b/600/600', false, 1),
-- Mango Fruit Drink
('b1000000-0000-0000-0000-000000000015', 'https://picsum.photos/seed/lal-mangodrink-15a/600/600', true, 0);
