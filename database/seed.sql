-- ====================================================================
-- TECFLIX - Semillas de Base de Datos (Español de México, UTF-8)
-- ====================================================================

-- 1. Insertar Usuarios
INSERT INTO users (id, email, password_hash, full_name, role, avatar_url, bio)
VALUES
(1, 'creador@tecflix.com', '$2a$10$P7pHtbKY5yEbeXDgBVTPwufmBQj2/4/VhFjP/.Zd0HpfAP6iWo1AO', 'Simón Productor', 'creator', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&h=200&fit=crop', 'Director cinematográfico y creador visual original en TECFLIX.'),
(2, 'suscriptor@tecflix.com', '$2a$10$ikHU2k9g/nnWOPx34G3QSudEdA8Z6mV185GPmCGQtGejnmVTrImd.', 'Ana Martínez', 'subscriber', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&h=200&fit=crop', 'Espectadora premium de TECFLIX.'),
(3, 'nuevo@tecflix.com', '$2a$10$ikHU2k9g/nnWOPx34G3QSudEdA8Z6mV185GPmCGQtGejnmVTrImd.', 'Carlos Gómez (En periodo de prueba)', 'subscriber', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop', 'Explorando catálogo en periodo inicial.')
ON CONFLICT (id) DO UPDATE SET 
  full_name = EXCLUDED.full_name,
  password_hash = EXCLUDED.password_hash,
  bio = EXCLUDED.bio;

-- 2. Skins de Perfil
INSERT INTO profile_skins (id, name, avatar_url, frame_style, glow_color, theme_accent, border_width, is_custom)
VALUES
(1, 'Violeta Neón Imperial', 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&h=200&fit=crop', 'neon_purple', '#a855f7', '#7c3aed', 3, FALSE),
(2, 'Matriz Cuántica Cian', 'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200&h=200&fit=crop', 'cyber_pulse', '#06b6d4', '#0891b2', 4, FALSE),
(3, 'Corona Dorada VIP', 'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=200&h=200&fit=crop', 'golden_vip', '#f59e0b', '#d97706', 4, FALSE),
(4, 'Llama Carmesí Estelar', 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=200&h=200&fit=crop', 'crimson_flame', '#ef4444', '#b91c1c', 3, FALSE),
(5, 'Nebulosa Holográfica', 'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?w=200&h=200&fit=crop', 'holographic', '#c084fc', '#9333ea', 5, FALSE),
(6, 'Sombra Obsidiana', 'https://images.unsplash.com/photo-1566492031773-4f4e44671857?w=200&h=200&fit=crop', 'obsidian_dark', '#94a3b8', '#475569', 2, FALSE)
ON CONFLICT (id) DO UPDATE SET 
  name = EXCLUDED.name,
  frame_style = EXCLUDED.frame_style,
  glow_color = EXCLUDED.glow_color,
  theme_accent = EXCLUDED.theme_accent;

-- 3. Perfiles de Usuario
INSERT INTO profiles (id, user_id, name, skin_id, is_kids, preferred_language)
VALUES
(1, 2, 'Ana Principal', 1, FALSE, 'es'),
(2, 2, 'Pekes Infantil', 5, TRUE, 'es'),
(3, 3, 'Carlos Tecnología', 2, FALSE, 'es'),
(4, 1, 'Simón Estudio', 3, FALSE, 'es')
ON CONFLICT (id) DO UPDATE SET 
  name = EXCLUDED.name,
  is_kids = EXCLUDED.is_kids;

-- 4. Métodos de Pago
INSERT INTO payment_methods (id, user_id, role_type, type, cardholder_name, card_brand, card_last4, exp_month, exp_year, provider_token, is_default, billing_address)
VALUES
(1, 2, 'subscriber', 'credit', 'Ana Martínez R.', 'Visa', '4242', 12, 2028, 'tok_sub_visa_4242', TRUE, 'Av. Principal 1040, Ciudad de México'),
(2, 2, 'subscriber', 'debit', 'Ana Martínez R.', 'Mastercard', '8812', 8, 2027, 'tok_sub_mc_8812', FALSE, 'Av. Principal 1040, Ciudad de México'),
(3, 1, 'creator', 'debit', 'Simón Productor', 'Mastercard', '9934', 11, 2029, 'tok_creator_payout_9934', TRUE, 'Parque Tecnológico 402, Monterrey'),
(4, 1, 'creator', 'credit', 'Simón Productor', 'American Express', '1004', 5, 2028, 'tok_creator_amex_1004', FALSE, 'Parque Tecnológico 402, Monterrey'),
(5, 3, 'subscriber', 'credit', 'Carlos Gómez P.', 'Visa', '5521', 3, 2029, 'tok_trial_visa_5521', TRUE, 'Avenida Central 222, CDMX')
ON CONFLICT (id) DO UPDATE SET 
  cardholder_name = EXCLUDED.cardholder_name,
  billing_address = EXCLUDED.billing_address;

-- 5. Suscripciones (Reglas de cobro: 2 videos y 1 día de prueba inicial)
INSERT INTO subscriptions (id, user_id, plan_name, status, trial_ends_at, billing_starts_at, videos_watched_count, max_free_videos, monthly_price, currency, payment_method_id, last_billed_at)
VALUES
(1, 2, 'Plan TECFLIX VIP Púrpura', 'active', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '4 days', 18, 2, 9.99, 'USD', 1, CURRENT_TIMESTAMP - INTERVAL '4 days')
ON CONFLICT (id) DO UPDATE SET 
  plan_name = EXCLUDED.plan_name,
  status = EXCLUDED.status;

INSERT INTO subscriptions (id, user_id, plan_name, status, trial_ends_at, billing_starts_at, videos_watched_count, max_free_videos, monthly_price, currency, payment_method_id)
VALUES
(2, 3, 'Plan TECFLIX Prueba', 'trial', CURRENT_TIMESTAMP + INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '1 day', 1, 2, 9.99, 'USD', 5)
ON CONFLICT (id) DO UPDATE SET 
  plan_name = EXCLUDED.plan_name,
  status = EXCLUDED.status,
  videos_watched_count = EXCLUDED.videos_watched_count;

-- 6. Transacciones de Cobro
INSERT INTO billing_transactions (id, user_id, subscription_id, payment_method_id, amount, currency, status, card_type, description, invoice_number)
VALUES
(1, 2, 1, 1, 9.99, 'USD', 'succeeded', 'credit', 'Membresía Mensual TECFLIX VIP', 'INV-TEC-2026-00891')
ON CONFLICT (id) DO UPDATE SET description = EXCLUDED.description;

-- 7. Categorías
INSERT INTO categories (id, name, slug, description)
VALUES
(1, 'Películas Destacadas', 'peliculas-destacadas', 'Grandes producciones cinematográficas en alta definición.'),
(2, 'Series & Originales TECFLIX', 'series-originales', 'Historias exclusivas producidas con estética violeta y visión futurista.'),
(3, 'Animación Digital 4K', 'animacion-digital', 'Creaciones visuales y modelado por computadora en alta definición.'),
(4, 'Comunidad de Creadores', 'comunidad-creadores', 'Videos subidos por creadores independientes a través de Google Cloud Storage.'),
(5, 'Documentales de Tecnología', 'documentales-tec', 'Análisis sobre computación en la nube, inteligencia artificial y streaming.')
ON CONFLICT (id) DO UPDATE SET 
  name = EXCLUDED.name,
  description = EXCLUDED.description;

-- 8. Videos de Demostración (Contenido 100% original y genérico, miniaturas CC0 sin logos ni marcas)
INSERT INTO videos (id, creator_id, category_id, title, description, duration_seconds, thumbnail_url, video_url, storage_type, gcs_bucket, gcs_object_key, views_count, is_featured, is_published, tags, release_year, rating)
VALUES
(
    1, 1, 1,
    'Demostración de Streaming TECFLIX',
    'Video técnico de alta definición para pruebas de streaming y rendimiento de red en la plataforma.',
    734,
    'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=1280&h=720&fit=crop',
    'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
    'gcs',
    'tecflix-global-videos-prod',
    'originals/streaming-demo-4k.mp4',
    1420,
    TRUE,
    TRUE,
    ARRAY['Demostración', 'Streaming', 'Alta Definición', 'Neón'],
    2026,
    '16+'
),
(
    2, 1, 3,
    'Animación y Modelado Digital',
    'Muestra técnica de animación por computadora y renderizado visual para pruebas de reproducción.',
    596,
    'https://images.unsplash.com/photo-1534447677768-be436bb09401?w=1280&h=720&fit=crop',
    'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
    'gcs',
    'tecflix-global-videos-prod',
    'animation/digital-animation-demo.mp4',
    3890,
    FALSE,
    TRUE,
    ARRAY['Animación', 'Familiar', 'Modelado', 'CGI'],
    2026,
    'Todo Público'
),
(
    3, 1, 2,
    'Ficción Cuántica y Exploración',
    'Producción audiovisual de prueba para evaluación de velocidad de transferencia y calidad.',
    888,
    'https://images.unsplash.com/photo-1578632767115-351597cf2477?w=1280&h=720&fit=crop',
    'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
    'gcs',
    'tecflix-global-videos-prod',
    'scifi/quantum-fiction-demo.mp4',
    2150,
    FALSE,
    TRUE,
    ARRAY['Ficción Cuántica', 'Espacio', 'Exploración', 'Tecnología'],
    2026,
    '13+'
),
(
    4, 1, 2,
    'Sinfonía y Acústica Espacial',
    'Demostración técnica de sincronización de audio multicanal y fidelidad sonora.',
    720,
    'https://images.unsplash.com/photo-1506703719100-a0f3a48c0f86?w=1280&h=720&fit=crop',
    'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
    'gcs',
    'tecflix-global-videos-prod',
    'sound/spatial-acoustics-demo.mp4',
    1875,
    FALSE,
    TRUE,
    ARRAY['Acústica', 'Música', 'Espacio', 'Audio'],
    2026,
    '16+'
),
(
    5, 1, 4,
    'Composición y Arte Digital',
    'Video de muestra para creadores de contenido enfocado en gradación de color y rango dinámico.',
    420,
    'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?w=1280&h=720&fit=crop',
    'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
    'gcs',
    'tecflix-global-videos-prod',
    'art/digital-composition-demo.mp4',
    940,
    FALSE,
    TRUE,
    ARRAY['Arte Digital', 'Creadores', 'Color', 'Producción'],
    2026,
    'Todo Público'
),
(
    6, 1, 5,
    'Tecnología en la Nube y Almacenamiento',
    'Explicación técnica de la arquitectura de entrega de video y almacenamiento en Google Cloud Storage.',
    600,
    'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=1280&h=720&fit=crop',
    'https://interactive-examples.mdn.mozilla.net/media/cc0-videos/flower.mp4',
    'gcs',
    'tecflix-global-videos-prod',
    'cloud/storage-architecture-demo.mp4',
    1290,
    FALSE,
    TRUE,
    ARRAY['Google Cloud', 'PostgreSQL', 'Infraestructura', 'Streaming'],
    2026,
    'Todo Público'
)
ON CONFLICT (id) DO UPDATE SET 
  title = EXCLUDED.title,
  description = EXCLUDED.description,
  thumbnail_url = EXCLUDED.thumbnail_url,
  category_id = EXCLUDED.category_id,
  tags = EXCLUDED.tags;

-- Ajuste de secuencias
SELECT setval('users_id_seq', (SELECT MAX(id) FROM users));
SELECT setval('profile_skins_id_seq', (SELECT MAX(id) FROM profile_skins));
SELECT setval('profiles_id_seq', (SELECT MAX(id) FROM profiles));
SELECT setval('payment_methods_id_seq', (SELECT MAX(id) FROM payment_methods));
SELECT setval('subscriptions_id_seq', (SELECT MAX(id) FROM subscriptions));
SELECT setval('billing_transactions_id_seq', (SELECT MAX(id) FROM billing_transactions));
SELECT setval('categories_id_seq', (SELECT MAX(id) FROM categories));
SELECT setval('videos_id_seq', (SELECT MAX(id) FROM videos));
