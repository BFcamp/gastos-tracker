-- Paso 3: tus gastos actuales (63) y tus límites.
-- Antes de correrlo:
--   1. Entrá una vez a la página con tu correo (así Supabase crea tu usuario).
--   2. Cambiá TU_CORREO@ejemplo.com por ese correo, en la línea de abajo.
-- Se puede correr más de una vez: no duplica nada.

do $$
declare
  uid uuid;
begin
  select id into uid from auth.users where email = 'TU_CORREO@ejemplo.com';
  if uid is null then
    raise exception 'No encontré ese correo. Entrá primero a la página con él y revisá que esté bien escrito.';
  end if;

  insert into public.gastos (id, user_id, descripcion, cat, monto, cuotas, moneda, plan_z, fecha, primer, nota, creado) values
    ('s001', uid, 'Plan Z (consumos agrupados de diciembre)', 'Plan Z agrupado', 62808.66, 3, 'ARS', false, null, '2026-11', null, 1796600000001),
    ('s002', uid, 'Mercado Pago', 'Regalos', 38251.71, 3, 'ARS', false, null, '2026-11', 'Regalo flores', 1796600000002),
    ('s003', uid, 'Market Uriburu', 'Supermercado', 10161.76, 2, 'ARS', false, null, '2026-11', null, 1796600000003),
    ('s004', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 11489.04, 3, 'ARS', false, null, '2026-11', null, 1796600000004),
    ('s005', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 7658.94, 3, 'ARS', false, null, '2026-11', null, 1796600000005),
    ('s006', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 9933.06, 3, 'ARS', false, null, '2026-11', null, 1796600000006),
    ('s007', uid, 'Batuk', 'Compras y equipamiento', 144969.9, 3, 'ARS', false, null, '2026-11', null, 1796600000007),
    ('s008', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 7658.94, 3, 'ARS', false, null, '2026-11', null, 1796600000008),
    ('s009', uid, 'Mercado Pago Movistar', 'Telefonía', 51762.33, 3, 'ARS', false, '2026-11-12', '2026-11', null, 1796600000009),
    ('s010', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 8736.15, 3, 'ARS', false, null, '2026-11', null, 1796600000010),
    ('s011', uid, 'Mercado Pago Gauss Online', 'Compras y equipamiento', 22894.14, 3, 'ARS', false, null, '2026-11', 'Yogurtera', 1796600000011),
    ('s012', uid, 'Mercado Pago Domesticables', 'Compras y equipamiento', 32989.98, 3, 'ARS', false, '2026-11-07', '2026-11', null, 1796600000012),
    ('s013', uid, 'Market Uriburu', 'Supermercado', 37575.0, 4, 'ARS', false, null, '2026-11', null, 1796600000013),
    ('s014', uid, 'Mercado Pago Burger King', 'Comida rápida', 27647.04, 4, 'ARS', false, null, '2026-11', null, 1796600000014),
    ('s015', uid, 'Mercado Pago Photostore', 'Compras y equipamiento', 61497.0, 3, 'ARS', false, null, '2026-11', null, 1796600000015),
    ('s016', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 7470.82, 2, 'ARS', false, null, '2026-11', null, 1796600000016),
    ('s017', uid, 'Market Uriburu', 'Supermercado', 11307.44, 4, 'ARS', false, null, '2026-11', null, 1796600000017),
    ('s018', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 11249.64, 3, 'ARS', false, null, '2026-11', null, 1796600000018),
    ('s019', uid, 'Market Uriburu', 'Supermercado', 12200.52, 4, 'ARS', false, null, '2026-10', null, 1796600000019),
    ('s020', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 7658.94, 3, 'ARS', false, null, '2026-10', null, 1796600000020),
    ('s021', uid, 'Market Uriburu', 'Supermercado', 21054.12, 4, 'ARS', false, null, '2026-10', null, 1796600000021),
    ('s022', uid, 'Mercado Pago Burger King', 'Comida rápida', 27233.04, 3, 'ARS', false, null, '2026-10', null, 1796600000022),
    ('s023', uid, 'Market Uriburu', 'Supermercado', 9959.0, 4, 'ARS', false, null, '2026-10', null, 1796600000023),
    ('s024', uid, 'Market Uriburu', 'Supermercado', 7984.52, 4, 'ARS', false, null, '2026-10', null, 1796600000024),
    ('s025', uid, 'Market Uriburu', 'Supermercado', 13979.28, 3, 'ARS', false, null, '2026-10', null, 1796600000025),
    ('s026', uid, 'Market Uriburu', 'Supermercado', 6263.0, 4, 'ARS', false, null, '2026-10', null, 1796600000026),
    ('s027', uid, 'Mercado Pago Chevallier', 'Transporte', 19999.98, 6, 'ARS', false, null, '2026-10', null, 1796600000027),
    ('s028', uid, 'Mercado Pago Movistar', 'Telefonía', 13121.85, 3, 'ARS', false, null, '2026-10', null, 1796600000028),
    ('s029', uid, 'Market Uriburu', 'Supermercado', 22583.2, 4, 'ARS', false, null, '2026-09', null, 1796600000029),
    ('s030', uid, 'Market Uriburu', 'Supermercado', 14476.04, 4, 'ARS', false, null, '2026-09', null, 1796600000030),
    ('s031', uid, 'Market Uriburu', 'Supermercado', 8299.0, 4, 'ARS', false, null, '2026-09', null, 1796600000031),
    ('s032', uid, 'Mercado Pago Dexter', 'Compras y equipamiento', 199998.0, 9, 'ARS', false, null, '2026-09', null, 1796600000032),
    ('s033', uid, 'Market Uriburu', 'Supermercado', 7130.0, 4, 'ARS', false, null, '2026-09', null, 1796600000033),
    ('s034', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 9909.18, 6, 'ARS', false, null, '2026-07', null, 1796600000034),
    ('s035', uid, 'Mercado Pago', 'Compras y equipamiento', 169999.92, 9, 'ARS', false, null, '2026-05', 'Paleta', 1796600000035),
    ('s036', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 7659.0, 3, 'ARS', false, '2026-11-26', '2026-12', null, 1796600000036),
    ('s037', uid, 'Uber', 'Transporte', 17891.0, 1, 'ARS', false, '2026-11-27', '2026-12', null, 1796600000037),
    ('s038', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 3999.0, 1, 'ARS', false, '2026-11-27', '2026-12', null, 1796600000038),
    ('s039', uid, 'Mercado Pago Coco', 'Cafés, kioscos y salidas', 3500.0, 1, 'ARS', false, '2026-11-27', '2026-12', 'Kiosco', 1796600000039),
    ('s040', uid, 'Farmacity', 'Farmacia', 19450.5, 1, 'ARS', true, '2026-11-28', '2026-12', 'Plan Z', 1796600000040),
    ('s041', uid, 'Mercado Pago Mochica', 'Cafés, kioscos y salidas', 99000.0, 1, 'ARS', false, '2026-11-28', '2026-12', 'Almuerzo', 1796600000041),
    ('s042', uid, 'Mercado Pago Kiosco', 'Cafés, kioscos y salidas', 3200.0, 1, 'ARS', false, '2026-11-28', '2026-12', null, 1796600000042),
    ('s043', uid, 'Market Uriburu', 'Supermercado', 34442.2, 4, 'ARS', false, '2026-11-29', '2026-12', null, 1796600000043),
    ('s044', uid, 'Mercado Pago Ricatti', 'Cafés, kioscos y salidas', 5200.0, 1, 'ARS', false, '2026-11-29', '2026-12', null, 1796600000044),
    ('s045', uid, 'Uber', 'Transporte', 3616.0, 1, 'ARS', false, '2026-11-29', '2026-12', '3.196 + 420 de propina', 1796600000045),
    ('s046', uid, 'Uber', 'Transporte', 11900.0, 1, 'ARS', false, '2026-11-30', '2026-12', '10.900 + 1.000 de propina', 1796600000046),
    ('s047', uid, 'Mercado Pago (café en Medrano)', 'Cafés, kioscos y salidas', 5646.09, 1, 'ARS', false, '2026-12-01', '2026-12', 'Café en Medrano', 1796600000047),
    ('s048', uid, 'DiDi', 'Transporte', 5003.0, 1, 'ARS', false, '2026-12-01', '2026-12', '4.400 + 603', 1796600000048),
    ('s049', uid, 'DiDi', 'Transporte', 2300.0, 1, 'ARS', false, '2026-12-01', '2026-12', null, 1796600000049),
    ('s050', uid, 'Mercado Pago Open 25', 'Cafés, kioscos y salidas', 5500.0, 1, 'ARS', false, '2026-12-01', '2026-12', null, 1796600000050),
    ('s051', uid, 'Uber', 'Transporte', 10367.0, 1, 'ARS', false, '2026-12-01', '2026-12', null, 1796600000051),
    ('s052', uid, 'Market Uriburu', 'Supermercado', 22584.0, 4, 'ARS', false, '2026-12-03', '2026-12', null, 1796600000052),
    ('s053', uid, 'Uber', 'Transporte', 18486.0, 1, 'ARS', false, '2026-12-04', '2026-12', null, 1796600000053),
    ('s054', uid, 'DiDi', 'Transporte', 6500.0, 1, 'ARS', false, '2026-12-04', '2026-12', null, 1796600000054),
    ('s055', uid, 'Mercado Pago (café de máquina)', 'Cafés, kioscos y salidas', 4000.0, 1, 'ARS', false, '2026-12-04', '2026-12', 'Café de máquina', 1796600000055),
    ('s056', uid, 'Market Uriburu', 'Supermercado', 22619.2, 1, 'ARS', true, '2026-12-05', '2026-12', 'Plan Z', 1796600000056),
    ('s057', uid, 'DiDi', 'Transporte', 4700.0, 1, 'ARS', false, '2026-12-05', '2026-12', null, 1796600000057),
    ('s058', uid, 'DiDi', 'Transporte', 5200.0, 1, 'ARS', false, '2026-12-05', '2026-12', null, 1796600000058),
    ('s059', uid, 'Uber', 'Transporte', 3628.0, 1, 'ARS', false, '2026-12-05', '2026-12', null, 1796600000059),
    ('s060', uid, 'Mercado Pago McDonald''s', 'Comida rápida', 11967.81, 3, 'ARS', false, '2026-12-05', '2026-12', null, 1796600000060),
    ('s061', uid, 'Fiambrería', 'Supermercado', 14900.0, 1, 'ARS', false, '2026-11-30', '2026-12', null, 1796600000061),
    ('s062', uid, 'Google', 'Suscripciones', 1.99, 1, 'USD', false, '2026-11-22', '2026-12', null, 1796600000062),
    ('s063', uid, 'YouTube', 'Suscripciones', 6.49, 1, 'USD', false, '2026-11-29', '2026-12', null, 1796600000063)
  on conflict (id) do nothing;

  insert into public.config (user_id, limite, extra, cierre)
  values (uid, 850000, 900000, 27)
  on conflict (user_id) do update set limite = excluded.limite, extra = excluded.extra, cierre = excluded.cierre;
end $$;
