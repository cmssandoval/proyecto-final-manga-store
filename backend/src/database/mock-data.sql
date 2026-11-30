SET client_encoding = 'UTF8';

-- Users
INSERT INTO users (email, full_name, display_name, password) VALUES
('system@system.com', 'System Control', 'System Control', 'unavailable_entry');

-- Roles
INSERT INTO roles (name) VALUES
('admin'),
('user');

-- User Role
INSERT INTO user_role (user_id, role_id) VALUES
((SELECT id FROM users WHERE email = 'system@system.com'), (SELECT id FROM roles WHERE name = 'admin'));

-- Mangas
INSERT INTO mangas (
   name, slug, description, volume, author, editorial, image_link, sku,
    origin, release_date, price, stock, user_id) VALUES 
(
    'Black Clover', 'black-clover-12', 'Asta y Yuno luchan por convertirse en el mago más poderoso del reino, enfrentando enemigos, misterios y una rivalidad intensa que define el destino del mundo.', 'Vol. 12', 'Yūki Tabata',
    'Shueisha', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/black-clover-32.jpg', 'SKU52745',
    'Japón', '2024-01-01', 14900, 47, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'Dorohedoro', 'dorohedoro-7', 'Un mundo extraño y brutal donde la magia, el caos y la supervivencia se mezclan en una historia salvaje, original y repleta de personajes inolvidables.', 'Vol. 7', 'Q Hayashida',
    'Nippon', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/dorohedoro-12.jpg', 'SKU54327',
    'Japón', '2026-10-18', 12500, 82, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'Nagatoro-san', 'nagatoro-san-16', 'Una historia ligera y encantadora con momentos cómicos, química juvenil y un tono muy agradable para quienes disfrutan del romance casual y lleno de personalidad.', 'Vol. 16', 'Nanashi',
    'Kodansha', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/dont-toy-with-me-miss-nagatoro-3.jpg', 'SKU2463',
    'Japón', '2026-09-20', 16200, 54, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'Kase-San & Yamada', 'kase-san-and-yamada-4', 'Un romance contemporáneo lleno de sensibilidad, cercanía y detalle, donde la conexión entre dos personajes se desarrolla con autenticidad y ternura.', 'Vol. 4', 'Hiromi Takashima',
    'Manga City', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/kase-san-and-yamada-4.jpg', 'SKU97365',
    'Japón', '2026-08-15', 15000, 103, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'One Punch Man', 'one-punch-man-8', 'Con una premisa increíblemente divertida, esta obra mezcla humor, acción y una mirada satírica sobre el género de superhéroes de una manera brillante.', 'Vol. 8', 'ONE',
    'Manga City', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/one-punch-man-8.jpg', 'SKU77813',
    'Japón', '2026-07-11', 17800, 33, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'Chainsmoker Cat', 'chainsmoker-cat-4', 'Un manga de tono desenfadado y divertido que se apoya en personajes extravagantes, situaciones absurdas y un estilo muy atractivo para una lectura relajada.', 'Vol. 4', 'Aoi Kuroda',
    'Manga City', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/yani-neko-4.jpg', 'SKU44735',
    'Japón', '2026-12-03', 10100, 200, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'Nana', 'nana-1', 'Una historia intensa y emotiva centrada en dos mujeres con caminos distintos pero conexiones profundas, con un retrato íntimo de la juventud y la identidad.', 'Vol. 1', 'Ai Yazawa',
    'Shonen Jump', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/nana-1.jpg', 'SKU17492',
    'Japón', '2026-06-28', 13600, 77, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'Jujutsu Kaisen', 'jujutsu-kaisen-18', 'Un joven con un poder sobrenatural se ve arrastrado a una batalla intensa contra maldiciones, con acción rápida, tensión emocional y una gran dosis de estilo visual.', 'Vol. 18', 'Gege Akutami',
    'Shueisha', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/jujutsu-jaisen-30.jpg', 'SKU72548',
    'Japón', '2026-11-01', 18400, 19, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'La Luna En Una Noche De Lluvia', 'la-luna-en-una-noche-de-lluvia-7', 'Kanon se alegra de que su hermana Rinne finalmente empiece a socializar e invite a una amiga a casa, mientras que en la escuela avanzan los preparativos para el festival cultural. En medio del trabajo para el maid café y los ensayos del concurso de coros, Saki nota inquieta a Kanon, quien termina confesándole a solas sus miedos sobre tomar pedidos y dirigir al grupo, revelando que ve este evento como una prueba decisiva para aprender a integrarse en la sociedad.', 'Vol. 7', 'Kuzushiro',
    'Panini', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/la-luna-en-una-noche-de-lluvia-7.jpg', 'SKU97860',
    'Japón', '2025-12-04', 16140, 100, (SELECT id FROM users WHERE email = 'system@system.com')
),
(
    'El Chico que Me Gusta No es un Chico', 'el-chico-que-me-gusta-no-es-un-chico-4', 'Tras el baile de promoción y la Navidad, con la graduación cerca, Mitsuki y Aya dan un paso decisivo para ir más allá de su amistad. Al mismo tiempo, Aya enfrenta la presión de los exámenes de acceso a la universidad y los retos del último año de bachillerato.', 'Vol. 4', 'Sumiko Arai',
    'Panini', 'https://vbjmbmhediculfifhced.supabase.co/storage/v1/object/public/Moonshelf/mangas/el-chico-que-me-gusta-no-es-un-chico-4.jpg', 'SKU27630',
    'Japón', '2026-12-03', 34190, 300, (SELECT id FROM users WHERE email = 'system@system.com')
);

-- Categories
INSERT INTO categories (name) VALUES
('Rom-com'),
('Romance'),
('Comedia'),
('Comedia negra'),
('Acción'),
('Terror'),
('Drama'),
('Yuri'),
('Slice of life'),
('Fantasía'),
('Fantasía mágica'),
('Fantasía oscura'),
('Superhéroes');

-- Demographic categories
INSERT INTO demographic_categories (name) VALUES
('Shonen'),
('Shojo'),
('Seinen'),
('Josei'),
('Kodomo');

-- Manga category
INSERT INTO manga_category (manga_id, category_id) VALUES
((SELECT id FROM mangas WHERE name = 'Black Clover'),(SELECT id FROM categories WHERE name = 'Acción')),
((SELECT id FROM mangas WHERE name = 'Black Clover'),(SELECT id FROM categories WHERE name = 'Fantasía mágica')),
((SELECT id FROM mangas WHERE name = 'Black Clover'),(SELECT id FROM categories WHERE name = 'Comedia')),

((SELECT id FROM mangas WHERE name = 'Dorohedoro'),(SELECT id FROM categories WHERE name = 'Acción')),
((SELECT id FROM mangas WHERE name = 'Dorohedoro'),(SELECT id FROM categories WHERE name = 'Fantasía oscura')),
((SELECT id FROM mangas WHERE name = 'Dorohedoro'),(SELECT id FROM categories WHERE name = 'Comedia')),

((SELECT id FROM mangas WHERE name = 'Nagatoro-san'),(SELECT id FROM categories WHERE name = 'Rom-com')),

((SELECT id FROM mangas WHERE name = 'Kase-San & Yamada'),(SELECT id FROM categories WHERE name = 'Yuri')),
((SELECT id FROM mangas WHERE name = 'Kase-San & Yamada'),(SELECT id FROM categories WHERE name = 'Slice of life')),

((SELECT id FROM mangas WHERE name = 'Jujutsu Kaisen'),(SELECT id FROM categories WHERE name = 'Acción')),
((SELECT id FROM mangas WHERE name = 'Jujutsu Kaisen'),(SELECT id FROM categories WHERE name = 'Fantasía oscura')),
((SELECT id FROM mangas WHERE name = 'Jujutsu Kaisen'),(SELECT id FROM categories WHERE name = 'Terror')),

((SELECT id FROM mangas WHERE name = 'Chainsmoker Cat'),(SELECT id FROM categories WHERE name = 'Comedia negra')),
((SELECT id FROM mangas WHERE name = 'Chainsmoker Cat'),(SELECT id FROM categories WHERE name = 'Slice of life')),
((SELECT id FROM mangas WHERE name = 'Chainsmoker Cat'),(SELECT id FROM categories WHERE name = 'Fantasía')),

((SELECT id FROM mangas WHERE name = 'One Punch Man'),(SELECT id FROM categories WHERE name = 'Acción')),
((SELECT id FROM mangas WHERE name = 'One Punch Man'),(SELECT id FROM categories WHERE name = 'Comedia')),
((SELECT id FROM mangas WHERE name = 'One Punch Man'),(SELECT id FROM categories WHERE name = 'Superhéroes')),

((SELECT id FROM mangas WHERE name = 'Nana'),(SELECT id FROM categories WHERE name = 'Drama')),
((SELECT id FROM mangas WHERE name = 'Nana'),(SELECT id FROM categories WHERE name = 'Romance')),
((SELECT id FROM mangas WHERE name = 'Nana'),(SELECT id FROM categories WHERE name = 'Slice of life')),

((SELECT id FROM mangas WHERE name = 'La Luna En Una Noche De Lluvia'),(SELECT id FROM categories WHERE name = 'Yuri')),
((SELECT id FROM mangas WHERE name = 'La Luna En Una Noche De Lluvia'),(SELECT id FROM categories WHERE name = 'Romance')),
((SELECT id FROM mangas WHERE name = 'La Luna En Una Noche De Lluvia'),(SELECT id FROM categories WHERE name = 'Drama')),

((SELECT id FROM mangas WHERE name = 'El Chico que Me Gusta No es un Chico'),(SELECT id FROM categories WHERE name = 'Yuri')),
((SELECT id FROM mangas WHERE name = 'El Chico que Me Gusta No es un Chico'),(SELECT id FROM categories WHERE name = 'Romance')),
((SELECT id FROM mangas WHERE name = 'El Chico que Me Gusta No es un Chico'),(SELECT id FROM categories WHERE name = 'Slice of life'));

-- Manga demographic category
INSERT INTO manga_demographic_category (manga_id, demographic_category_id) VALUES
((SELECT id FROM mangas WHERE name = 'Black Clover'),(SELECT id FROM demographic_categories WHERE name = 'Shonen')),
((SELECT id FROM mangas WHERE name = 'Dorohedoro'),(SELECT id FROM demographic_categories WHERE name = 'Seinen')),
((SELECT id FROM mangas WHERE name = 'Nagatoro-san'),(SELECT id FROM demographic_categories WHERE name = 'Shonen')),
((SELECT id FROM mangas WHERE name = 'Kase-San & Yamada'),(SELECT id FROM demographic_categories WHERE name = 'Shojo')),
((SELECT id FROM mangas WHERE name = 'Jujutsu Kaisen'),(SELECT id FROM demographic_categories WHERE name = 'Shonen')),
((SELECT id FROM mangas WHERE name = 'Chainsmoker Cat'),(SELECT id FROM demographic_categories WHERE name = 'Seinen')),
((SELECT id FROM mangas WHERE name = 'One Punch Man'),(SELECT id FROM demographic_categories WHERE name = 'Seinen')),
((SELECT id FROM mangas WHERE name = 'Nana'),(SELECT id FROM demographic_categories WHERE name = 'Shojo')),
((SELECT id FROM mangas WHERE name = 'La Luna En Una Noche De Lluvia'),(SELECT id FROM demographic_categories WHERE name = 'Seinen')),
((SELECT id FROM mangas WHERE name = 'El Chico que Me Gusta No es un Chico'),(SELECT id FROM demographic_categories WHERE name = 'Shojo'));
