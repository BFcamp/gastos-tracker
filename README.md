# Gastos de tarjeta

Página para cargar los gastos de la tarjeta de crédito, ver en qué se va la plata en cada resumen, simular las compras en Plan Z en 1, 2 o 3 cuotas y controlar un límite propio por resumen.

Es una página estática: no necesita compilación. Los datos se guardan en Supabase y cada usuario ve solo los suyos.

## Archivos

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La página completa |
| `config.js` | La dirección y la clave pública de tu proyecto de Supabase |
| `supabase/01_tablas.sql` | Crea las tablas `gastos` y `config` con sus reglas de seguridad |
| `supabase/02_datos.sql` | Importa los 63 gastos actuales y los límites (850.000, 900.000, cierre el 27) |

## Puesta en marcha

### 1. Supabase

1. Creá un proyecto nuevo en [supabase.com](https://supabase.com) o usá uno que ya tengas.
2. Entrá a **SQL Editor**, pegá el contenido de `supabase/01_tablas.sql` y tocá **Run**.
3. En **Project Settings > API** copiá la **Project URL** y la clave **anon public**, y pegalas en `config.js`.

### 2. GitHub

1. Creá un repositorio nuevo, por ejemplo `gastos-tarjeta`. Puede ser privado.
2. Subí todos los archivos de esta carpeta:

```bash
cd gastos-tarjeta
git init
git add .
git commit -m "Primera versión"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/gastos-tarjeta.git
git push -u origin main
```

### 3. Vercel

1. En [vercel.com](https://vercel.com) tocá **Add New > Project** e importá el repositorio.
2. En **Framework Preset** elegí **Other** y dejá el resto como está: no hay comando de compilación.
3. Tocá **Deploy**. Vercel te da una dirección, por ejemplo `gastos-tarjeta.vercel.app`.

Cada vez que subas un cambio a GitHub, Vercel publica la versión nueva solo.

### 4. Inicio de sesión

1. En Supabase, **Authentication > URL Configuration**:
   - En **Site URL** poné la dirección de Vercel, por ejemplo `https://gastos-tarjeta.vercel.app`.
   - En **Redirect URLs** agregá esa misma dirección.
2. Abrí la página, escribí tu correo y tocá **Mandame el enlace**.
3. Abrí el enlace del correo **en el mismo dispositivo y navegador** donde lo pediste.

Para no permitir que otras personas creen cuentas: después de entrar vos por primera vez, en **Authentication > Sign In / Providers** desactivá **Allow new users to sign up**.

### 5. Importar tus gastos

1. Abrí `supabase/02_datos.sql` y cambiá `TU_CORREO@ejemplo.com` por el correo con el que entraste.
2. Pegalo en **SQL Editor** y tocá **Run**.
3. Volvé a la página: tenés que ver el resumen de diciembre de 2026 en $576.900,56.

## Cómo funciona

- **Resumen:** una compra hecha después del día de cierre entra en el resumen del mes siguiente. Cada cuota cae en un resumen distinto a partir del primero.
- **Límite:** el usado es el total en pesos del resumen actual. Las cuotas de los meses siguientes se ven en Gastos, en "Ya comprometido en los próximos resúmenes".
- **Plan Z:** las compras marcadas así no entran en las categorías y tienen su propio recuadro, donde podés simular 1, 2 o 3 cuotas antes de guardar.
- **Dólares:** se muestran aparte y no cuentan para el límite.

## Probar en tu computadora

Hace falta un servidor local, porque el enlace de inicio de sesión no funciona abriendo el archivo directamente:

```bash
npx serve .
```

Agregá `http://localhost:3000` en **Redirect URLs** de Supabase.
