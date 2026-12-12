-- Fictional demo data. Only loaded with the "demo" Spring profile.
-- Every demo account uses the password: password123
-- example.com is a domain reserved for documentation, so these addresses reach no one.

INSERT INTO users (email, password_hash, display_name, role, locale) VALUES
    ('customer@example.com', '$2y$10$w9.4CJkB7C2pHIE8VKhsO.hIIDl7j/88j6gCsY0qhGGqKWcLCj2jm', '王小明', 'CUSTOMER', 'zh-TW'),
    ('customer.jp@example.com', '$2y$10$w9.4CJkB7C2pHIE8VKhsO.hIIDl7j/88j6gCsY0qhGGqKWcLCj2jm', '山田花子', 'CUSTOMER', 'ja'),
    ('owner1@example.com', '$2y$10$w9.4CJkB7C2pHIE8VKhsO.hIIDl7j/88j6gCsY0qhGGqKWcLCj2jm', '林店長', 'OWNER', 'zh-TW'),
    ('owner2@example.com', '$2y$10$w9.4CJkB7C2pHIE8VKhsO.hIIDl7j/88j6gCsY0qhGGqKWcLCj2jm', '陳店長', 'OWNER', 'zh-TW'),
    ('owner3@example.com', '$2y$10$w9.4CJkB7C2pHIE8VKhsO.hIIDl7j/88j6gCsY0qhGGqKWcLCj2jm', '佐藤店長', 'OWNER', 'ja'),
    ('owner4@example.com', '$2y$10$w9.4CJkB7C2pHIE8VKhsO.hIIDl7j/88j6gCsY0qhGGqKWcLCj2jm', '鈴木店長', 'OWNER', 'ja');

INSERT INTO shops (owner_id, name, description, address, phone, timezone, slot_minutes)
SELECT u.id, s.name, s.description, s.address, s.phone, s.timezone, s.slot_minutes
FROM (VALUES
    ('owner1@example.com', '森日咖啡', '安靜的巷弄咖啡館，提供手沖咖啡與自製甜點，適合讀書和小聚。',
        '台北市大安區示範路一段 12 號', '02-0000-0001', 'Asia/Taipei', 60),
    ('owner2@example.com', '青石髮藝', '一對一剪髮與護髮服務，每個時段只接待一位客人。',
        '台北市信義區範例街 88 號', '02-0000-0002', 'Asia/Taipei', 60),
    ('owner3@example.com', 'ひだまり整体院', '肩こり・腰痛のケアを中心とした完全予約制の整体院です。',
        '東京都渋谷区サンプル町 1-2-3', '03-0000-0003', 'Asia/Tokyo', 30),
    ('owner4@example.com', 'そば処 すずね', '石臼挽きの手打ちそばをお楽しみいただける個室席のご予約を承ります。',
        '東京都台東区テスト町 4-5-6', '03-0000-0004', 'Asia/Tokyo', 90)
) AS s(owner_email, name, description, address, phone, timezone, slot_minutes)
JOIN users u ON u.email = s.owner_email;

-- 森日咖啡: Tue-Sun 10:00-18:00 (closed Monday)
INSERT INTO business_hours (shop_id, day_of_week, open_time, close_time)
SELECT s.id, d, TIME '10:00', TIME '18:00'
FROM shops s, generate_series(2, 7) AS d WHERE s.name = '森日咖啡';

-- 青石髮藝: Mon-Sat 11:00-20:00 (closed Sunday)
INSERT INTO business_hours (shop_id, day_of_week, open_time, close_time)
SELECT s.id, d, TIME '11:00', TIME '20:00'
FROM shops s, generate_series(1, 6) AS d WHERE s.name = '青石髮藝';

-- ひだまり整体院: every day except Wednesday, 09:00-19:00
INSERT INTO business_hours (shop_id, day_of_week, open_time, close_time)
SELECT s.id, d, TIME '09:00', TIME '19:00'
FROM shops s, generate_series(1, 7) AS d WHERE s.name = 'ひだまり整体院' AND d <> 3;

-- そば処 すずね: Thu-Mon 11:00-20:00 (closed Tue/Wed)
INSERT INTO business_hours (shop_id, day_of_week, open_time, close_time)
SELECT s.id, d, TIME '11:00', TIME '20:00'
FROM shops s, generate_series(1, 7) AS d WHERE s.name = 'そば処 すずね' AND d NOT IN (2, 3);
