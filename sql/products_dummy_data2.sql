INSERT INTO brands (id, name, slug, logo_url, description, website_url, is_active) VALUES
('b1a1a1a1-0001-4000-8000-000000000006', 'Terra Outdoors',    'terra-outdoors',    'https://cdn.example.com/brands/terra.png',   'Camping, hiking, and outdoor gear.',           'https://terra.example.com',    TRUE),
('b1a1a1a1-0001-4000-8000-000000000007', 'Pixel Forge',       'pixel-forge',       'https://cdn.example.com/brands/pixel.png',   'PC gaming peripherals and accessories.',       'https://pixelforge.example.com', TRUE),
('b1a1a1a1-0001-4000-8000-000000000008', 'Bloom Botanics',    'bloom-botanics',    'https://cdn.example.com/brands/bloom.png',   'Indoor plants, planters, and care supplies.',  'https://bloom.example.com',    TRUE),
('b1a1a1a1-0001-4000-8000-000000000009', 'Northwind Kitchen', 'northwind-kitchen', 'https://cdn.example.com/brands/northwind.png','Everyday cookware and bakeware.',              'https://northwind.example.com',TRUE),
('b1a1a1a1-0001-4000-8000-000000000010', 'Cobalt Audio',      'cobalt-audio',      'https://cdn.example.com/brands/cobalt.png',  'Studio monitors and pro audio gear.',          'https://cobalt.example.com',   TRUE);

INSERT INTO categories (id, parent_id, name, slug, path, position) VALUES
('c0000000-0000-4000-8000-000000000011', NULL,                                                     'Outdoors',           'outdoors',           '/outdoors',                                  4),
('c0000000-0000-4000-8000-000000000012', NULL,                                                     'Gaming',             'gaming',             '/gaming',                                    5),
('c0000000-0000-4000-8000-000000000013', NULL,                                                     'Plants',             'plants',             '/plants',                                    6),
('c0000000-0000-4000-8000-000000000014', 'c0000000-0000-4000-8000-000000000011',                  'Camping',            'camping',            '/outdoors/camping',                          1),
('c0000000-0000-4000-8000-000000000015', 'c0000000-0000-4000-8000-000000000011',                  'Hiking',             'hiking',             '/outdoors/hiking',                           2),
('c0000000-0000-4000-8000-000000000016', 'c0000000-0000-4000-8000-000000000012',                  'Keyboards',          'keyboards',          '/gaming/keyboards',                          1),
('c0000000-0000-4000-8000-000000000017', 'c0000000-0000-4000-8000-000000000012',                  'Mice',               'mice',               '/gaming/mice',                               2),
('c0000000-0000-4000-8000-000000000018', 'c0000000-0000-4000-8000-000000000013',                  'Indoor Plants',      'indoor-plants',      '/plants/indoor-plants',                      1),
('c0000000-0000-4000-8000-000000000019', 'c0000000-0000-4000-8000-000000000013',                  'Planters',           'planters',           '/plants/planters',                           2),
('c0000000-0000-4000-8000-000000000020', 'c0000000-0000-4000-8000-000000000003',                  'Bakeware',           'bakeware',           '/home-kitchen/bakeware',                     3),
('c0000000-0000-4000-8000-000000000021', 'c0000000-0000-4000-8000-000000000001',                  'Monitors',           'monitors',           '/electronics/monitors',                      3),
('c0000000-0000-4000-8000-000000000022', 'c0000000-0000-4000-8000-000000000001',                  'Cables',             'cables',             '/electronics/cables',                        4);

INSERT INTO attributes (id, name, type, is_variant) VALUES
('a0000000-0000-4000-8000-000000000008', 'Storage (GB)',  'number', TRUE),
('a0000000-0000-4000-8000-000000000009', 'Switch Type',   'select', TRUE),
('a0000000-0000-4000-8000-000000000010', 'DPI',           'number', TRUE),
('a0000000-0000-4000-8000-000000000011', 'Plant Size',    'select', TRUE),
('a0000000-0000-4000-8000-000000000012', 'Pot Color',     'select', TRUE),
('a0000000-0000-4000-8000-000000000013', 'Volume (L)',    'number', TRUE),
('a0000000-0000-4000-8000-000000000014', 'Waterproof',    'boolean',FALSE),
('a0000000-0000-4000-8000-000000000015', 'Warranty (yrs)','number', FALSE);

INSERT INTO products (id, name, slug, description, short_desc, brand_id, status) VALUES
-- Terra Outdoors (8)
('11111111-0000-4000-8000-000000000011', 'Terra 2-Person Tent',            'terra-2p-tent',           'Ultralight 3-season backpacking tent with aluminum poles and waterproof rainfly.',        'Ultralight 2-person backpacking tent.',        'b1a1a1a1-0001-4000-8000-000000000006', 'published'),
('11111111-0000-4000-8000-000000000012', 'Terra Sleeping Bag',             'terra-sleeping-bag',      'Mummy-style sleeping bag rated for 20°F with compressible synthetic fill.',               '20°F mummy sleeping bag.',                     'b1a1a1a1-0001-4000-8000-000000000006', 'published'),
('11111111-0000-4000-8000-000000000013', 'Terra Camp Stove',               'terra-camp-stove',        'Compact single-burner propane stove with piezo ignition and windscreen.',                 'Single-burner camp stove.',                    'b1a1a1a1-0001-4000-8000-000000000006', 'published'),
('11111111-0000-4000-8000-000000000014', 'Terra Hiking Poles',             'terra-hiking-poles',      'Pair of collapsible aluminum trekking poles with cork grips.',                            'Collapsible trekking poles.',                  'b1a1a1a1-0001-4000-8000-000000000006', 'published'),
('11111111-0000-4000-8000-000000000015', 'Terra 40L Backpack',             'terra-40l-backpack',      'Ventilated 40L hiking backpack with hydration sleeve and rain cover.',                    '40L ventilated hiking pack.',                  'b1a1a1a1-0001-4000-8000-000000000006', 'published'),
('11111111-0000-4000-8000-000000000016', 'Terra Headlamp 400',             'terra-headlamp-400',      '400-lumen rechargeable headlamp with red night mode and IPX7 rating.',                    '400-lumen rechargeable headlamp.',             'b1a1a1a1-0001-4000-8000-000000000006', 'published'),
('11111111-0000-4000-8000-000000000017', 'Terra Water Filter',             'terra-water-filter',      'Squeeze-style hollow-fiber water filter removes 99.99% of bacteria.',                     'Hollow-fiber squeeze water filter.',           'b1a1a1a1-0001-4000-8000-000000000006', 'draft'),
('11111111-0000-4000-8000-000000000018', 'Terra Camp Chair',               'terra-camp-chair',        'Lightweight folding camp chair with cup holder and carry bag.',                          'Folding camp chair.',                          'b1a1a1a1-0001-4000-8000-000000000006', 'published'),

-- Pixel Forge (7)
('11111111-0000-4000-8000-000000000019', 'Pixel Forge Mechanical Keyboard K87', 'pf-mech-kb-k87',     '87-key hot-swappable mechanical keyboard with RGB backlight and USB-C.',                'Hot-swap 87-key mechanical keyboard.',         'b1a1a1a1-0001-4000-8000-000000000007', 'published'),
('11111111-0000-4000-8000-000000000020', 'Pixel Forge Gaming Mouse M1',     'pf-gaming-mouse-m1',    'Lightweight 26,000 DPI optical gaming mouse with 8 programmable buttons.',               '26K DPI lightweight gaming mouse.',            'b1a1a1a1-0001-4000-8000-000000000007', 'published'),
('11111111-0000-4000-8000-000000000021', 'Pixel Forge XL Mousepad',         'pf-xl-mousepad',        'Extended cloth mousepad with stitched edges and non-slip rubber base.',                  'Extended stitched cloth mousepad.',            'b1a1a1a1-0001-4000-8000-000000000007', 'published'),
('11111111-0000-4000-8000-000000000022', 'Pixel Forge USB-C Hub 7-in-1',    'pf-usbc-hub-7in1',      '7-in-1 USB-C hub with HDMI 4K, SD, microSD, and 100W pass-through charging.',            '7-in-1 USB-C hub with 4K HDMI.',               'b1a1a1a1-0001-4000-8000-000000000007', 'published'),
('11111111-0000-4000-8000-000000000023', 'Pixel Forge Streaming Mic',       'pf-streaming-mic',      'USB condenser microphone with cardioid pickup and zero-latency monitoring.',             'USB cardioid streaming microphone.',           'b1a1a1a1-0001-4000-8000-000000000007', 'published'),
('11111111-0000-4000-8000-000000000024', 'Pixel Forge Webcam 1080p',        'pf-webcam-1080p',       '1080p60 webcam with auto-focus and dual noise-canceling mics.',                          '1080p60 webcam with dual mics.',               'b1a1a1a1-0001-4000-8000-000000000007', 'published'),
('11111111-0000-4000-8000-000000000025', 'Pixel Forge Controller Grip',     'pf-controller-grip',    'Ergonomic silicone grip case for wireless controllers.',                                 'Silicone controller grip case.',               'b1a1a1a1-0001-4000-8000-000000000007', 'archived'),

-- Bloom Botanics (7)
('11111111-0000-4000-8000-000000000026', 'Bloom Monstera Deliciosa',        'bloom-monstera',        'Live Monstera Deliciosa in a 6-inch nursery pot. Ships with care card.',                 'Live Monstera in 6" pot.',                     'b1a1a1a1-0001-4000-8000-000000000008', 'published'),
('11111111-0000-4000-8000-000000000027', 'Bloom Snake Plant',               'bloom-snake-plant',     'Hardy Sansevieria in a 6-inch pot. Thrives in low light.',                               'Hardy snake plant in 6" pot.',                 'b1a1a1a1-0001-4000-8000-000000000008', 'published'),
('11111111-0000-4000-8000-000000000028', 'Bloom Fiddle Leaf Fig',           'bloom-fiddle-leaf-fig', 'Ficus lyrata in an 8-inch pot, approximately 24 inches tall.',                           'Fiddle leaf fig, 24" tall.',                   'b1a1a1a1-0001-4000-8000-000000000008', 'published'),
('11111111-0000-4000-8000-000000000029', 'Bloom Ceramic Planter',           'bloom-ceramic-planter', 'Glazed ceramic planter with drainage hole and matching saucer.',                         'Glazed ceramic planter with saucer.',          'b1a1a1a1-0001-4000-8000-000000000008', 'published'),
('11111111-0000-4000-8000-000000000030', 'Bloom Self-Watering Pot',         'bloom-self-watering-pot','Self-watering planter with reservoir, ideal for vacations.',                            'Self-watering planter with reservoir.',        'b1a1a1a1-0001-4000-8000-000000000008', 'published'),
('11111111-0000-4000-8000-000000000031', 'Bloom Indoor Plant Food',         'bloom-plant-food',      'Balanced liquid fertilizer for indoor plants, 8 oz concentrate.',                        '8 oz liquid plant fertilizer.',                'b1a1a1a1-0001-4000-8000-000000000008', 'published'),
('11111111-0000-4000-8000-000000000032', 'Bloom Moisture Meter',            'bloom-moisture-meter',  'Analog soil moisture meter for indoor and outdoor plants.',                              'Analog soil moisture meter.',                  'b1a1a1a1-0001-4000-8000-000000000008', 'draft'),

-- Northwind Kitchen (6)
('11111111-0000-4000-8000-000000000033', 'Northwind Sheet Pan Set',         'nw-sheet-pan-set',      'Set of 3 non-stick aluminized steel sheet pans (quarter, half, full).',                  'Set of 3 non-stick sheet pans.',               'b1a1a1a1-0001-4000-8000-000000000009', 'published'),
('11111111-0000-4000-8000-000000000034', 'Northwind Mixing Bowls',          'nw-mixing-bowls',       'Set of 5 stainless steel mixing bowls with non-slip bottoms.',                           'Set of 5 stainless mixing bowls.',             'b1a1a1a1-0001-4000-8000-000000000009', 'published'),
('11111111-0000-4000-8000-000000000035', 'Northwind Chef Knife 8"',         'nw-chef-knife-8',       'High-carbon stainless steel 8-inch chef knife with ergonomic handle.',                   '8" high-carbon chef knife.',                   'b1a1a1a1-0001-4000-8000-000000000009', 'published'),
('11111111-0000-4000-8000-000000000036', 'Northwind Cast Iron Dutch Oven',  'nw-dutch-oven',         'Enameled cast iron 5.5 qt Dutch oven, oven-safe to 500°F.',                              '5.5 qt enameled Dutch oven.',                  'b1a1a1a1-0001-4000-8000-000000000009', 'published'),
('11111111-0000-4000-8000-000000000037', 'Northwind Silicone Spatula Set',  'nw-spatula-set',        'Set of 4 heat-resistant silicone spatulas with wooden handles.',                         'Set of 4 silicone spatulas.',                  'b1a1a1a1-0001-4000-8000-000000000009', 'published'),
('11111111-0000-4000-8000-000000000038', 'Northwind Bread Proofing Basket', 'nw-proofing-basket',    '10-inch banneton proofing basket with linen liner and scraper.',                         '10" banneton proofing basket.',                'b1a1a1a1-0001-4000-8000-000000000009', 'published'),

-- Cobalt Audio (7)
('11111111-0000-4000-8000-000000000039', 'Cobalt Studio Monitor 5"',        'cobalt-monitor-5',      'Active 5-inch studio monitor with 100W bi-amplification and XLR/TRS inputs.',            '5" active studio monitor.',                    'b1a1a1a1-0001-4000-8000-000000000010', 'published'),
('11111111-0000-4000-8000-000000000040', 'Cobalt Studio Monitor 8"',        'cobalt-monitor-8',      'Active 8-inch studio monitor with 150W bi-amplification and DSP room correction.',       '8" active studio monitor with DSP.',           'b1a1a1a1-0001-4000-8000-000000000010', 'published'),
('11111111-0000-4000-8000-000000000041', 'Cobalt Audio Interface 2x2',      'cobalt-interface-2x2',  'USB-C 2-in / 2-out audio interface with 24-bit/192kHz conversion.',                      '2x2 USB-C audio interface.',                   'b1a1a1a1-0001-4000-8000-000000000010', 'published'),
('11111111-0000-4000-8000-000000000042', 'Cobalt Condenser Mic CM-1',       'cobalt-condenser-cm1',  'Large-diaphragm condenser microphone with cardioid pattern and shock mount.',            'Large-diaphragm condenser mic.',               'b1a1a1a1-0001-4000-8000-000000000010', 'published'),
('11111111-0000-4000-8000-000000000043', 'Cobalt Studio Headphones',        'cobalt-studio-hp',      'Closed-back over-ear studio headphones with 45mm drivers.',                              'Closed-back studio headphones.',               'b1a1a1a1-0001-4000-8000-000000000010', 'published'),
('11111111-0000-4000-8000-000000000044', 'Cobalt XLR Cable 10ft',           'cobalt-xlr-10ft',       'Balanced 10 ft XLR cable with oxygen-free copper conductors.',                           '10 ft balanced XLR cable.',                    'b1a1a1a1-0001-4000-8000-000000000010', 'published'),
('11111111-0000-4000-8000-000000000045', 'Cobalt Pop Filter',               'cobalt-pop-filter',     'Dual-layer mesh pop filter with adjustable gooseneck.',                                  'Dual-layer mesh pop filter.',                  'b1a1a1a1-0001-4000-8000-000000000010', 'published'),

-- Aurora Electronics (extras, 2)
('11111111-0000-4000-8000-000000000046', 'Aurora USB-C Cable 2m',           'aurora-usbc-2m',        'Braided USB-C to USB-C cable, 100W PD, 2 meters.',                                       '2m braided USB-C 100W cable.',                 'b1a1a1a1-0001-4000-8000-000000000001', 'published'),
('11111111-0000-4000-8000-000000000047', 'Aurora 27" 4K Monitor',           'aurora-27-4k-monitor',  '27-inch 4K IPS monitor with HDR400 and USB-C 90W power delivery.',                       '27" 4K IPS USB-C monitor.',                    'b1a1a1a1-0001-4000-8000-000000000001', 'published'),

-- Nimbus Athletics (extras, 3)
('11111111-0000-4000-8000-000000000048', 'Nimbus Yoga Mat',                 'nimbus-yoga-mat',       '6mm non-slip TPE yoga mat with carrying strap.',                                         '6mm non-slip TPE yoga mat.',                   'b1a1a1a1-0001-4000-8000-000000000002', 'published'),
('11111111-0000-4000-8000-000000000049', 'Nimbus Resistance Bands',         'nimbus-resistance-bands','Set of 5 latex resistance bands with door anchor and handles.',                         'Set of 5 resistance bands.',                   'b1a1a1a1-0001-4000-8000-000000000002', 'published'),
('11111111-0000-4000-8000-000000000050', 'Nimbus Water Bottle 750ml',       'nimbus-water-bottle',   'Insulated stainless steel 750ml bottle, keeps drinks cold 24h.',                         'Insulated 750ml stainless bottle.',            'b1a1a1a1-0001-4000-8000-000000000002', 'draft');

INSERT INTO product_variants (id, product_id, sku, barcode, price, compare_price, weight_grams, dimensions, is_default, status) VALUES
-- Terra 2P Tent (color)
('22222222-0000-4000-8000-000000000025', '11111111-0000-4000-8000-000000000011', 'TER-2PT-GRN',  '8901234568001', 249.00, 299.00, 2200, '{"l":55,"w":18,"h":18,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000026', '11111111-0000-4000-8000-000000000011', 'TER-2PT-ORG',  '8901234568002', 249.00, 299.00, 2200, '{"l":55,"w":18,"h":18,"unit":"cm"}', FALSE, 'active'),

-- Terra Sleeping Bag (temp rating)
('22222222-0000-4000-8000-000000000027', '11111111-0000-4000-8000-000000000012', 'TER-SB-20F-REG','8901234568003', 119.00, 139.00, 1400, '{"l":40,"w":20,"h":20,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000028', '11111111-0000-4000-8000-000000000012', 'TER-SB-20F-LNG','8901234568004', 129.00, 149.00, 1550, '{"l":45,"w":20,"h":20,"unit":"cm"}', FALSE, 'active'),

-- Terra Camp Stove (single)
('22222222-0000-4000-8000-000000000029', '11111111-0000-4000-8000-000000000013', 'TER-CS-STD',   '8901234568005', 59.00,  NULL,   380, '{"l":12,"w":10,"h":6,"unit":"cm"}',  TRUE,  'active'),

-- Terra Hiking Poles (color)
('22222222-0000-4000-8000-000000000030', '11111111-0000-4000-8000-000000000014', 'TER-HP-BLK',   '8901234568006', 79.00,  99.00,  520, '{"l":65,"w":5,"h":5,"unit":"cm"}',   TRUE,  'active'),
('22222222-0000-4000-8000-000000000031', '11111111-0000-4000-8000-000000000014', 'TER-HP-SLV',   '8901234568007', 79.00,  99.00,  520, '{"l":65,"w":5,"h":5,"unit":"cm"}',   FALSE, 'active'),

-- Terra 40L Backpack (color)
('22222222-0000-4000-8000-000000000032', '11111111-0000-4000-8000-000000000015', 'TER-BP40-BLK', '8901234568008', 139.00, 169.00, 1200, '{"l":60,"w":30,"h":25,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000033', '11111111-0000-4000-8000-000000000015', 'TER-BP40-BLU', '8901234568009', 139.00, 169.00, 1200, '{"l":60,"w":30,"h":25,"unit":"cm"}', FALSE, 'active'),

-- Terra Headlamp
('22222222-0000-4000-8000-000000000034', '11111111-0000-4000-8000-000000000016', 'TER-HL400',    '8901234568010', 45.00,  55.00,  95,  '{"l":8,"w":6,"h":5,"unit":"cm"}',    TRUE,  'active'),

-- Terra Water Filter
('22222222-0000-4000-8000-000000000035', '11111111-0000-4000-8000-000000000017', 'TER-WF-STD',   '8901234568011', 35.00,  NULL,   140, '{"l":18,"w":8,"h":8,"unit":"cm"}',   TRUE,  'active'),

-- Terra Camp Chair
('22222222-0000-4000-8000-000000000036', '11111111-0000-4000-8000-000000000018', 'TER-CC-GRN',   '8901234568012', 49.00,  59.00,  900, '{"l":40,"w":20,"h":20,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000037', '11111111-0000-4000-8000-000000000018', 'TER-CC-GRY',   '8901234568013', 49.00,  59.00,  900, '{"l":40,"w":20,"h":20,"unit":"cm"}', FALSE, 'active'),

-- Pixel Forge Keyboard (switch type + color)
('22222222-0000-4000-8000-000000000038', '11111111-0000-4000-8000-000000000019', 'PF-K87-RED-BLK','8901234568014', 109.00, 129.00, 950, '{"l":36,"w":14,"h":4,"unit":"cm"}',  TRUE,  'active'),
('22222222-0000-4000-8000-000000000039', '11111111-0000-4000-8000-000000000019', 'PF-K87-BRN-BLK','8901234568015', 109.00, 129.00, 950, '{"l":36,"w":14,"h":4,"unit":"cm"}',  FALSE, 'active'),
('22222222-0000-4000-8000-000000000040', '11111111-0000-4000-8000-000000000019', 'PF-K87-BLU-WHT','8901234568016', 114.00, NULL,   950, '{"l":36,"w":14,"h":4,"unit":"cm"}',  FALSE, 'active'),

-- Pixel Forge Mouse (color)
('22222222-0000-4000-8000-000000000041', '11111111-0000-4000-8000-000000000020', 'PF-M1-BLK',    '8901234568017', 59.00,  69.00,  68,  '{"l":13,"w":7,"h":4,"unit":"cm"}',   TRUE,  'active'),
('22222222-0000-4000-8000-000000000042', '11111111-0000-4000-8000-000000000020', 'PF-M1-WHT',    '8901234568018', 59.00,  69.00,  68,  '{"l":13,"w":7,"h":4,"unit":"cm"}',   FALSE, 'active'),

-- Pixel Forge Mousepad
('22222222-0000-4000-8000-000000000043', '11111111-0000-4000-8000-000000000021', 'PF-XLMP-BLK',  '8901234568019', 25.00,  35.00,  480, '{"l":90,"w":40,"h":1,"unit":"cm"}',  TRUE,  'active'),

-- Pixel Forge USB-C Hub
('22222222-0000-4000-8000-000000000044', '11111111-0000-4000-8000-000000000022', 'PF-HUB7-GRY',  '8901234568020', 69.00,  89.00,  120, '{"l":12,"w":6,"h":2,"unit":"cm"}',   TRUE,  'active'),

-- Pixel Forge Streaming Mic
('22222222-0000-4000-8000-000000000045', '11111111-0000-4000-8000-000000000023', 'PF-MIC-BLK',   '8901234568021', 89.00,  109.00, 480, '{"l":18,"w":12,"h":10,"unit":"cm"}', TRUE,  'active'),

-- Pixel Forge Webcam
('22222222-0000-4000-8000-000000000046', '11111111-0000-4000-8000-000000000024', 'PF-WC-1080',   '8901234568022', 79.00,  99.00,  150, '{"l":10,"w":8,"h":6,"unit":"cm"}',   TRUE,  'active'),

-- Pixel Forge Controller Grip
('22222222-0000-4000-8000-000000000047', '11111111-0000-4000-8000-000000000025', 'PF-CG-BLK',    '8901234568023', 19.00,  NULL,   110, '{"l":17,"w":11,"h":5,"unit":"cm"}',  TRUE,  'discontinued'),

-- Bloom Monstera (pot color)
('22222222-0000-4000-8000-000000000048', '11111111-0000-4000-8000-000000000026', 'BLM-MON-WHT',  '8901234568024', 39.00,  49.00,  700, '{"l":20,"w":20,"h":45,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000049', '11111111-0000-4000-8000-000000000026', 'BLM-MON-BLK',  '8901234568025', 39.00,  49.00,  700, '{"l":20,"w":20,"h":45,"unit":"cm"}', FALSE, 'active'),

-- Bloom Snake Plant (pot color)
('22222222-0000-4000-8000-000000000050', '11111111-0000-4000-8000-000000000027', 'BLM-SNK-WHT',  '8901234568026', 29.00,  NULL,   550, '{"l":18,"w":18,"h":40,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000051', '11111111-0000-4000-8000-000000000027', 'BLM-SNK-BLK',  '8901234568027', 29.00,  NULL,   550, '{"l":18,"w":18,"h":40,"unit":"cm"}', FALSE, 'active'),

-- Bloom Fiddle Leaf Fig
('22222222-0000-4000-8000-000000000052', '11111111-0000-4000-8000-000000000028', 'BLM-FLF-24',   '8901234568028', 69.00,  89.00,  2400, '{"l":30,"w":30,"h":70,"unit":"cm"}', TRUE,  'active'),

-- Bloom Ceramic Planter (color + size)
('22222222-0000-4000-8000-000000000053', '11111111-0000-4000-8000-000000000029', 'BLM-CP-WHT-6', '8901234568029', 24.00,  NULL,   850, '{"l":16,"w":16,"h":15,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000054', '11111111-0000-4000-8000-000000000029', 'BLM-CP-BLK-6', '8901234568030', 24.00,  NULL,   850, '{"l":16,"w":16,"h":15,"unit":"cm"}', FALSE, 'active'),
('22222222-0000-4000-8000-000000000055', '11111111-0000-4000-8000-000000000029', 'BLM-CP-WHT-8', '8901234568031', 32.00,  NULL,   1350,'{"l":20,"w":20,"h":19,"unit":"cm"}', FALSE, 'active'),

-- Bloom Self-Watering Pot (color)
('22222222-0000-4000-8000-000000000056', '11111111-0000-4000-8000-000000000030', 'BLM-SWP-WHT',  '8901234568032', 34.00,  44.00,  1100,'{"l":22,"w":22,"h":24,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000057', '11111111-0000-4000-8000-000000000030', 'BLM-SWP-GRN',  '8901234568033', 34.00,  44.00,  1100,'{"l":22,"w":22,"h":24,"unit":"cm"}', FALSE, 'active'),

-- Bloom Plant Food
('22222222-0000-4000-8000-000000000058', '11111111-0000-4000-8000-000000000031', 'BLM-PF-8OZ',   '8901234568034', 14.00,  NULL,   300, '{"l":10,"w":6,"h":6,"unit":"cm"}',   TRUE,  'active'),

-- Bloom Moisture Meter
('22222222-0000-4000-8000-000000000059', '11111111-0000-4000-8000-000000000032', 'BLM-MM-STD',   '8901234568035', 12.00,  NULL,   90,  '{"l":28,"w":5,"h":3,"unit":"cm"}',   TRUE,  'active'),

-- Northwind Sheet Pan Set
('22222222-0000-4000-8000-000000000060', '11111111-0000-4000-8000-000000000033', 'NW-SPS-3',     '8901234568036', 39.00,  49.00,  1900,'{"l":45,"w":33,"h":6,"unit":"cm"}',  TRUE,  'active'),

-- Northwind Mixing Bowls
('22222222-0000-4000-8000-000000000061', '11111111-0000-4000-8000-000000000034', 'NW-MB-5',      '8901234568037', 45.00,  59.00,  2100,'{"l":30,"w":30,"h":15,"unit":"cm"}', TRUE,  'active'),

-- Northwind Chef Knife
('22222222-0000-4000-8000-000000000062', '11111111-0000-4000-8000-000000000035', 'NW-CK-8',      '8901234568038', 55.00,  69.00,  260, '{"l":33,"w":5,"h":3,"unit":"cm"}',   TRUE,  'active'),

-- Northwind Dutch Oven (color)
('22222222-0000-4000-8000-000000000063', '11111111-0000-4000-8000-000000000036', 'NW-DO-55-RED', '8901234568039', 89.00,  119.00, 5400,'{"l":35,"w":28,"h":18,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000064', '11111111-0000-4000-8000-000000000036', 'NW-DO-55-BLU', '8901234568040', 89.00,  119.00, 5400,'{"l":35,"w":28,"h":18,"unit":"cm"}', FALSE, 'active'),
('22222222-0000-4000-8000-000000000065', '11111111-0000-4000-8000-000000000036', 'NW-DO-55-CRM', '8901234568041', 89.00,  119.00, 5400,'{"l":35,"w":28,"h":18,"unit":"cm"}', FALSE, 'active'),

-- Northwind Silicone Spatula Set (color)
('22222222-0000-4000-8000-000000000066', '11111111-0000-4000-8000-000000000037', 'NW-SS-MLT',    '8901234568042', 22.00,  NULL,   320, '{"l":30,"w":10,"h":5,"unit":"cm"}',  TRUE,  'active'),
('22222222-0000-4000-8000-000000000067', '11111111-0000-4000-8000-000000000037', 'NW-SS-BLK',    '8901234568043', 22.00,  NULL,   320, '{"l":30,"w":10,"h":5,"unit":"cm"}',  FALSE, 'active'),

-- Northwind Proofing Basket
('22222222-0000-4000-8000-000000000068', '11111111-0000-4000-8000-000000000038', 'NW-PB-10',     '8901234568044', 24.00,  NULL,   420, '{"l":26,"w":26,"h":9,"unit":"cm"}',  TRUE,  'active'),

-- Cobalt Monitor 5 (color)
('22222222-0000-4000-8000-000000000069', '11111111-0000-4000-8000-000000000039', 'COB-M5-BLK',   '8901234568045', 199.00, 239.00, 5200,'{"l":30,"w":22,"h":28,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000070', '11111111-0000-4000-8000-000000000039', 'COB-M5-WHT',   '8901234568046', 199.00, 239.00, 5200,'{"l":30,"w":22,"h":28,"unit":"cm"}', FALSE, 'active'),

-- Cobalt Monitor 8
('22222222-0000-4000-8000-000000000071', '11111111-0000-4000-8000-000000000040', 'COB-M8-BLK',   '8901234568047', 299.00, 349.00, 8900,'{"l":38,"w":28,"h":34,"unit":"cm"}', TRUE,  'active'),

-- Cobalt Interface
('22222222-0000-4000-8000-000000000072', '11111111-0000-4000-8000-000000000041', 'COB-AI-2X2',   '8901234568048', 149.00, 179.00, 480, '{"l":16,"w":12,"h":5,"unit":"cm"}',  TRUE,  'active'),

-- Cobalt Condenser Mic
('22222222-0000-4000-8000-000000000073', '11111111-0000-4000-8000-000000000042', 'COB-CM1',      '8901234568049', 129.00, 159.00, 620, '{"l":20,"w":14,"h":8,"unit":"cm"}',  TRUE,  'active'),

-- Cobalt Studio Headphones
('22222222-0000-4000-8000-000000000074', '11111111-0000-4000-8000-000000000043', 'COB-SHP',      '8901234568050', 99.00,  119.00, 320, '{"l":20,"w":18,"h":9,"unit":"cm"}',  TRUE,  'active'),

-- Cobalt XLR Cable (length)
('22222222-0000-4000-8000-000000000075', '11111111-0000-4000-8000-000000000044', 'COB-XLR-10',   '8901234568051', 19.00,  NULL,   380, '{"l":25,"w":25,"h":5,"unit":"cm"}',  TRUE,  'active'),
('22222222-0000-4000-8000-000000000076', '11111111-0000-4000-8000-000000000044', 'COB-XLR-20',   '8901234568052', 27.00,  NULL,   720, '{"l":28,"w":28,"h":5,"unit":"cm"}',  FALSE, 'active'),

-- Cobalt Pop Filter
('22222222-0000-4000-8000-000000000077', '11111111-0000-4000-8000-000000000045', 'COB-PF',       '8901234568053', 15.00,  NULL,   180, '{"l":20,"w":15,"h":4,"unit":"cm"}',  TRUE,  'active'),

-- Aurora USB-C Cable (length)
('22222222-0000-4000-8000-000000000078', '11111111-0000-4000-8000-000000000046', 'AUR-USBC-1M',  '8901234568054', 14.00,  NULL,   60,  '{"l":12,"w":12,"h":2,"unit":"cm"}',  FALSE, 'active'),
('22222222-0000-4000-8000-000000000079', '11111111-0000-4000-8000-000000000046', 'AUR-USBC-2M',  '8901234568055', 19.00,  NULL,   95,  '{"l":14,"w":14,"h":2,"unit":"cm"}',  TRUE,  'active'),

-- Aurora 27" 4K Monitor
('22222222-0000-4000-8000-000000000080', '11111111-0000-4000-8000-000000000047', 'AUR-27-4K',    '8901234568056', 449.00, 499.00, 6800,'{"l":62,"w":42,"h":20,"unit":"cm"}', TRUE,  'active'),

-- Nimbus Yoga Mat (thickness)
('22222222-0000-4000-8000-000000000081', '11111111-0000-4000-8000-000000000048', 'NIM-YM-6-PUR', '8901234568057', 39.00,  49.00,  900, '{"l":62,"w":15,"h":15,"unit":"cm"}', TRUE,  'active'),
('22222222-0000-4000-8000-000000000082', '11111111-0000-4000-8000-000000000048', 'NIM-YM-6-BLU', '8901234568058', 39.00,  49.00,  900, '{"l":62,"w":15,"h":15,"unit":"cm"}', FALSE, 'active'),

-- Nimbus Resistance Bands
('22222222-0000-4000-8000-000000000083', '11111111-0000-4000-8000-000000000049', 'NIM-RB-5',     '8901234568059', 29.00,  39.00,  780, '{"l":22,"w":18,"h":6,"unit":"cm"}',  TRUE,  'active'),

-- Nimbus Water Bottle (color)
('22222222-0000-4000-8000-000000000084', '11111111-0000-4000-8000-000000000050', 'NIM-WB-BLK',   '8901234568060', 24.00,  NULL,   380, '{"l":28,"w":8,"h":8,"unit":"cm"}',   TRUE,  'active'),
('22222222-0000-4000-8000-000000000085', '11111111-0000-4000-8000-000000000050', 'NIM-WB-SGE',   '8901234568061', 24.00,  NULL,   380, '{"l":28,"w":8,"h":8,"unit":"cm"}',   FALSE, 'active');

INSERT INTO variant_attributes (variant_id, attribute_id, value) VALUES
-- Terra 2P Tent (color)
('22222222-0000-4000-8000-000000000025', 'a0000000-0000-4000-8000-000000000001', 'Green'),
('22222222-0000-4000-8000-000000000026', 'a0000000-0000-4000-8000-000000000001', 'Orange'),

-- Terra Sleeping Bag (size)
('22222222-0000-4000-8000-000000000027', 'a0000000-0000-4000-8000-000000000002', 'Regular'),
('22222222-0000-4000-8000-000000000028', 'a0000000-0000-4000-8000-000000000002', 'Long'),

-- Terra Hiking Poles (color)
('22222222-0000-4000-8000-000000000030', 'a0000000-0000-4000-8000-000000000001', 'Black'),
('22222222-0000-4000-8000-000000000031', 'a0000000-0000-4000-8000-000000000001', 'Silver'),

-- Terra 40L Backpack (color)
('22222222-0000-4000-8000-000000000032', 'a0000000-0000-4000-8000-000000000001', 'Black'),
('22222222-0000-4000-8000-000000000033', 'a0000000-0000-4000-8000-000000000001', 'Blue'),

-- Terra Camp Chair (color)
('22222222-0000-4000-8000-000000000036', 'a0000000-0000-4000-8000-000000000001', 'Green'),
('22222222-0000-4000-8000-000000000037', 'a0000000-0000-4000-8000-000000000001', 'Gray'),

-- Pixel Forge Keyboard (switch + color)
('22222222-0000-4000-8000-000000000038', 'a0000000-0000-4000-8000-000000000009', 'Red'),
('22222222-0000-4000-8000-000000000038', 'a0000000-0000-4000-8000-000000000001', 'Black'),
('22222222-0000-4000-8000-000000000039', 'a0000000-0000-4000-8000-000000000009', 'Brown'),
('22222222-0000-4000-8000-000000000039', 'a0000000-0000-4000-8000-000000000001', 'Black'),
('22222222-0000-4000-8000-000000000040', 'a0000000-0000-4000-8000-000000000009', 'Blue'),
('22222222-0000-4000-8000-000000000040', 'a0000000-0000-4000-8000-000000000001', 'White'),

-- Pixel Forge Mouse (color)
('22222222-0000-4000-8000-000000000041', 'a0000000-0000-4000-8000-000000000001', 'Black'),
('22222222-0000-4000-8000-000000000042', 'a0000000-0000-4000-8000-000000000001', 'White'),

-- Bloom Monstera (pot color)
('22222222-0000-4000-8000-000000000048', 'a0000000-0000-4000-8000-000000000012', 'White'),
('22222222-0000-4000-8000-000000000049', 'a0000000-0000-4000-8000-000000000012', 'Black'),

-- Bloom Snake Plant (pot color)
('22222222-0000-4000-8000-000000000050', 'a0000000-0000-4000-8000-000000000012', 'White'),
('22222222-0000-4000-8000-000000000051', 'a0000000-0000-4000-8000-000000000012', 'Black'),

-- Bloom Ceramic Planter (color + size)
('22222222-0000-4000-8000-000000000053', 'a0000000-0000-4000-8000-000000000012', 'White'),
('22222222-0000-4000-8000-000000000053', 'a0000000-0000-4000-8000-000000000002', '6 inch'),
('22222222-0000-4000-8000-000000000054', 'a0000000-0000-4000-8000-000000000012', 'Black'),
('22222222-0000-4000-8000-000000000054', 'a0000000-0000-4000-8000-000000000002', '6 inch'),
('22222222-0000-4000-8000-000000000055', 'a0000000-0000-4000-8000-000000000012', 'White'),
('22222222-0000-4000-8000-000000000055', 'a0000000-0000-4000-8000-000000000002', '8 inch'),

-- Bloom Self-Watering Pot (color)
('22222222-0000-4000-8000-000000000056', 'a0000000-0000-4000-8000-000000000012', 'White'),
('22222222-0000-4000-8000-000000000057', 'a0000000-0000-4000-8000-000000000012', 'Green'),

-- Northwind Dutch Oven (color)
('22222222-0000-4000-8000-000000000063', 'a0000000-0000-4000-8000-000000000001', 'Red'),
('22222222-0000-4000-8000-000000000064', 'a0000000-0000-4000-8000-000000000001', 'Blue'),
('22222222-0000-4000-8000-000000000065', 'a0000000-0000-4000-8000-000000000001', 'Cream'),

-- Northwind Silicone Spatulas (color)
('22222222-0000-4000-8000-000000000066', 'a0000000-0000-4000-8000-000000000001', 'Multicolor'),
('22222222-0000-4000-8000-000000000067', 'a0000000-0000-4000-8000-000000000001', 'Black'),

-- Cobalt Monitor 5 (color)
('22222222-0000-4000-8000-000000000069', 'a0000000-0000-4000-8000-000000000001', 'Black'),
('22222222-0000-4000-8000-000000000070', 'a0000000-0000-4000-8000-000000000001', 'White'),

-- Cobalt XLR Cable (length)
('22222222-0000-4000-8000-000000000075', 'a0000000-0000-4000-8000-000000000002', '10 ft'),
('22222222-0000-4000-8000-000000000076', 'a0000000-0000-4000-8000-000000000002', '20 ft'),

-- Aurora USB-C Cable (length)
('22222222-0000-4000-8000-000000000078', 'a0000000-0000-4000-8000-000000000002', '1 m'),
('22222222-0000-4000-8000-000000000079', 'a0000000-0000-4000-8000-000000000002', '2 m'),

-- Nimbus Yoga Mat (color)
('22222222-0000-4000-8000-000000000081', 'a0000000-0000-4000-8000-000000000001', 'Purple'),
('22222222-0000-4000-8000-000000000082', 'a0000000-0000-4000-8000-000000000001', 'Blue'),

-- Nimbus Water Bottle (color)
('22222222-0000-4000-8000-000000000084', 'a0000000-0000-4000-8000-000000000001', 'Black'),
('22222222-0000-4000-8000-000000000085', 'a0000000-0000-4000-8000-000000000001', 'Sage');

INSERT INTO product_media (id, product_id, variant_id, url, alt_text, position, type) VALUES
('33333333-0000-4000-8000-000000000027', '11111111-0000-4000-8000-000000000011', NULL, 'https://cdn.example.com/products/terra-2pt-1.jpg', 'Terra 2-Person Tent pitched', 1, 'image'),
('33333333-0000-4000-8000-000000000028', '11111111-0000-4000-8000-000000000011', NULL, 'https://cdn.example.com/products/terra-2pt-2.jpg', 'Terra 2-Person Tent packed', 2, 'image'),
('33333333-0000-4000-8000-000000000029', '11111111-0000-4000-8000-000000000012', NULL, 'https://cdn.example.com/products/terra-sb-1.jpg',  'Terra Sleeping Bag', 1, 'image'),
('33333333-0000-4000-8000-000000000030', '11111111-0000-4000-8000-000000000013', NULL, 'https://cdn.example.com/products/terra-cs-1.jpg',  'Terra Camp Stove', 1, 'image'),
('33333333-0000-4000-8000-000000000031', '11111111-0000-4000-8000-000000000014', NULL, 'https://cdn.example.com/products/terra-hp-1.jpg',  'Terra Hiking Poles', 1, 'image'),
('33333333-0000-4000-8000-000000000032', '11111111-0000-4000-8000-000000000015', NULL, 'https://cdn.example.com/products/terra-bp-1.jpg',  'Terra 40L Backpack', 1, 'image'),
('33333333-0000-4000-8000-000000000033', '11111111-0000-4000-8000-000000000016', NULL, 'https://cdn.example.com/products/terra-hl-1.jpg',  'Terra Headlamp 400', 1, 'image'),
('33333333-0000-4000-8000-000000000034', '11111111-0000-4000-8000-000000000017', NULL, 'https://cdn.example.com/products/terra-wf-1.jpg',  'Terra Water Filter', 1, 'image'),
('33333333-0000-4000-8000-000000000035', '11111111-0000-4000-8000-000000000018', NULL, 'https://cdn.example.com/products/terra-cc-1.jpg',  'Terra Camp Chair', 1, 'image'),

('33333333-0000-4000-8000-000000000036', '11111111-0000-4000-8000-000000000019', NULL, 'https://cdn.example.com/products/pf-k87-1.jpg',    'Pixel Forge K87 Keyboard', 1, 'image'),
('33333333-0000-4000-8000-000000000037', '11111111-0000-4000-8000-000000000019', NULL, 'https://cdn.example.com/products/pf-k87-video.mp4','Pixel Forge K87 Keyboard demo', 2, 'video'),
('33333333-0000-4000-8000-000000000038', '11111111-0000-4000-8000-000000000020', NULL, 'https://cdn.example.com/products/pf-m1-1.jpg',     'Pixel Forge Gaming Mouse M1', 1, 'image'),
('33333333-0000-4000-8000-000000000039', '11111111-0000-4000-8000-000000000021', NULL, 'https://cdn.example.com/products/pf-xlmp-1.jpg',   'Pixel Forge XL Mousepad', 1, 'image'),
('33333333-0000-4000-8000-000000000040', '11111111-0000-4000-8000-000000000022', NULL, 'https://cdn.example.com/products/pf-hub7-1.jpg',   'Pixel Forge USB-C Hub', 1, 'image'),
('33333333-0000-4000-8000-000000000041', '11111111-0000-4000-8000-000000000023', NULL, 'https://cdn.example.com/products/pf-mic-1.jpg',    'Pixel Forge Streaming Mic', 1, 'image'),
('33333333-0000-4000-8000-000000000042', '11111111-0000-4000-8000-000000000024', NULL, 'https://cdn.example.com/products/pf-wc-1.jpg',     'Pixel Forge Webcam', 1, 'image'),
('33333333-0000-4000-8000-000000000043', '11111111-0000-4000-8000-000000000025', NULL, 'https://cdn.example.com/products/pf-cg-1.jpg',     'Pixel Forge Controller Grip', 1, 'image'),

('33333333-0000-4000-8000-000000000044', '11111111-0000-4000-8000-000000000026', NULL, 'https://cdn.example.com/products/bloom-mon-1.jpg',  'Bloom Monstera Deliciosa', 1, 'image'),
('33333333-0000-4000-8000-000000000045', '11111111-0000-4000-8000-000000000027', NULL, 'https://cdn.example.com/products/bloom-snk-1.jpg',  'Bloom Snake Plant', 1, 'image'),
('33333333-0000-4000-8000-000000000046', '11111111-0000-4000-8000-000000000028', NULL, 'https://cdn.example.com/products/bloom-flf-1.jpg',  'Bloom Fiddle Leaf Fig', 1, 'image'),
('33333333-0000-4000-8000-000000000047', '11111111-0000-4000-8000-000000000029', NULL, 'https://cdn.example.com/products/bloom-cp-1.jpg',   'Bloom Ceramic Planter', 1, 'image'),
('33333333-0000-4000-8000-000000000048', '11111111-0000-4000-8000-000000000030', NULL, 'https://cdn.example.com/products/bloom-swp-1.jpg',  'Bloom Self-Watering Pot', 1, 'image'),
('33333333-0000-4000-8000-000000000049', '11111111-0000-4000-8000-000000000031', NULL, 'https://cdn.example.com/products/bloom-pf-1.jpg',   'Bloom Indoor Plant Food', 1, 'image'),
('33333333-0000-4000-8000-000000000050', '11111111-0000-4000-8000-000000000032', NULL, 'https://cdn.example.com/products/bloom-mm-1.jpg',   'Bloom Moisture Meter', 1, 'image'),

('33333333-0000-4000-8000-000000000051', '11111111-0000-4000-8000-000000000033', NULL, 'https://cdn.example.com/products/nw-sps-1.jpg',   'Northwind Sheet Pan Set', 1, 'image'),
('33333333-0000-4000-8000-000000000052', '11111111-0000-4000-8000-000000000034', NULL, 'https://cdn.example.com/products/nw-mb-1.jpg',    'Northwind Mixing Bowls', 1, 'image'),
('33333333-0000-4000-8000-000000000053', '11111111-0000-4000-8000-000000000035', NULL, 'https://cdn.example.com/products/nw-ck-1.jpg',    'Northwind Chef Knife 8"', 1, 'image'),
('33333333-0000-4000-8000-000000000054', '11111111-0000-4000-8000-000000000036', NULL, 'https://cdn.example.com/products/nw-do-1.jpg',    'Northwind Dutch Oven', 1, 'image'),
('33333333-0000-4000-8000-000000000055', '11111111-0000-4000-8000-000000000037', NULL, 'https://cdn.example.com/products/nw-ss-1.jpg',    'Northwind Silicone Spatula Set', 1, 'image'),
('33333333-0000-4000-8000-000000000056', '11111111-0000-4000-8000-000000000038', NULL, 'https://cdn.example.com/products/nw-pb-1.jpg',    'Northwind Bread Proofing Basket', 1, 'image'),

('33333333-0000-4000-8000-000000000057', '11111111-0000-4000-8000-000000000039', NULL, 'https://cdn.example.com/products/cob-m5-1.jpg',  'Cobalt Studio Monitor 5"', 1, 'image'),
('33333333-0000-4000-8000-000000000058', '11111111-0000-4000-8000-000000000040', NULL, 'https://cdn.example.com/products/cob-m8-1.jpg',  'Cobalt Studio Monitor 8"', 1, 'image'),
('33333333-0000-4000-8000-000000000059', '11111111-0000-4000-8000-000000000041', NULL, 'https://cdn.example.com/products/cob-ai-1.jpg',  'Cobalt Audio Interface', 1, 'image'),
('33333333-0000-4000-8000-000000000060', '11111111-0000-4000-8000-000000000042', NULL, 'https://cdn.example.com/products/cob-cm1-1.jpg', 'Cobalt Condenser Mic CM-1', 1, 'image'),
('33333333-0000-4000-8000-000000000061', '11111111-0000-4000-8000-000000000043', NULL, 'https://cdn.example.com/products/cob-shp-1.jpg', 'Cobalt Studio Headphones', 1, 'image'),
('33333333-0000-4000-8000-000000000062', '11111111-0000-4000-8000-000000000044', NULL, 'https://cdn.example.com/products/cob-xlr-1.jpg', 'Cobalt XLR Cable', 1, 'image'),
('33333333-0000-4000-8000-000000000063', '11111111-0000-4000-8000-000000000045', NULL, 'https://cdn.example.com/products/cob-pf-1.jpg',  'Cobalt Pop Filter', 1, 'image'),

('33333333-0000-4000-8000-000000000064', '11111111-0000-4000-8000-000000000046', NULL, 'https://cdn.example.com/products/aur-usbc-1.jpg', 'Aurora USB-C Cable', 1, 'image'),
('33333333-0000-4000-8000-000000000065', '11111111-0000-4000-8000-000000000047', NULL, 'https://cdn.example.com/products/aur-27-4k-1.jpg','Aurora 27" 4K Monitor', 1, 'image'),
('33333333-0000-4000-8000-000000000066', '11111111-0000-4000-8000-000000000048', NULL, 'https://cdn.example.com/products/nim-ym-1.jpg',   'Nimbus Yoga Mat', 1, 'image'),
('33333333-0000-4000-8000-000000000067', '11111111-0000-4000-8000-000000000049', NULL, 'https://cdn.example.com/products/nim-rb-1.jpg',   'Nimbus Resistance Bands', 1, 'image'),
('33333333-0000-4000-8000-000000000068', '11111111-0000-4000-8000-000000000050', NULL, 'https://cdn.example.com/products/nim-wb-1.jpg',   'Nimbus Water Bottle', 1, 'image');