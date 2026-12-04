# HSSE-MARICRUZ

Plataforma web multi-cliente para gestionar la documentación de cumplimiento normativo. Arranca con la
**NOM-031-STPS-2011** (Construcción – Condiciones de seguridad y salud en el trabajo) y está diseñada para sumar
otras normas cargando solo un archivo semilla.

Unidades del Sistema Internacional (m, m², m³, kg, °C). Fechas DD/MM/AAAA, zona horaria America/Mexico_City.

## Estado

Fase 1 (MVP), primera entrega:

- Inicio de sesión con enlace mágico y protección de rutas (`src/proxy.ts`).
- Alta guiada de 4 pasos: empresa → obra (superficie en m², altura en m, clasificación automática) →
  actividades de riesgo → invitación de usuarios.
- Detalle de obra: checklist por numeral con % de cumplimiento; "Cumple" exige un documento vigente ligado y
  "No aplica" exige justificación.
- Nube documental por carpeta: carga de hasta 50 MB con huella SHA-256, versiones que nunca se sobrescriben,
  envío a revisión, historial y descarga con URL temporal registrada en bitácora.
- Bandeja "Pendientes de mi revisión" con aprobar o rechazar (quien sube no aprueba).
- Panel con semáforo global y por obra.

Fase 0 (preparación):

- Esquema de base de datos multi-norma con RLS, flujo de aprobación y bitácora inmutable
  (`supabase/migrations/`).
- Catálogo NOM-031: 96 requisitos en 20 carpetas, validados por la especialista
  (`seed/normas/nom031.json`, generado desde `docs/catalogo-nom031-v04.xlsx`, hoja "Catálogo", 446 criterios).
- Interfaz inicial con los tokens visuales: panel, catálogo, clasificador de obra e inicio de sesión.
- Pruebas: clasificación (Vitest) y reglas de negocio y RLS en Postgres (`supabase/tests/`).

## Estructura

| Ruta | Contenido |
| --- | --- |
| `docs/catalogo-nom031-v04.xlsx` | Catálogo oficial de criterios v0.4 (la especialista llena "Validación Maricruz") |
| `scripts/catalogo-a-semilla.ts` | xlsx → `seed/normas/nom031.json` |
| `scripts/semilla-a-sql.ts` | `seed/normas/*.json` → `supabase/seed.sql` |
| `supabase/migrations/` | Esquema, RLS, triggers, vistas de % de cumplimiento, bucket de almacenamiento |
| `supabase/tests/` | Simulador mínimo de Supabase y pruebas SQL |
| `src/lib/normas/` | Clasificación de obra (numeral 7) y aplicabilidad de requisitos |
| `src/app/` | Aplicación Next.js (App Router) |

## Instalación local

Requisitos: Node.js 22 o superior.

```bash
npm install
cp .env.example .env.local   # llena las llaves de Supabase
npm run dev                  # http://localhost:3000
```

Sin llaves de Supabase funcionan el panel, el catálogo y el clasificador; el inicio de sesión las necesita.

## Variables de entorno

| Variable | Dónde se obtiene |
| --- | --- |
| `NEXT_PUBLIC_SUPABASE_URL` | Supabase → Project Settings → API |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Supabase → Project Settings → API |
| `SUPABASE_SERVICE_ROLE_KEY` | Supabase → Project Settings → API (solo servidor) |
| `NEXT_PUBLIC_SITE_URL` | URL de Vercel, p. ej. `https://hsse-maricruz.vercel.app` (enlaces de invitación) |
| `RESEND_API_KEY` | resend.com (alertas por correo, fase 2) |

Usa un proyecto de Supabase distinto para desarrollo, staging y producción.

## Base de datos (Supabase)

1. Crea un proyecto en [supabase.com](https://supabase.com) (región más cercana a México).
2. Aplica las migraciones con la CLI de Supabase:
   ```bash
   npx supabase link --project-ref <ref-del-proyecto>
   npx supabase db push
   ```
3. Carga la semilla de normas: ejecuta `supabase/seed.sql` en el editor SQL de Supabase, o
   `psql "<cadena de conexión>" -f supabase/seed.sql`. Es idempotente: se puede volver a correr al actualizar el catálogo.
4. En Authentication → URL Configuration pon como Site URL la dirección de Vercel y agrega
   `https://<tu-dominio>/auth/callback` en Redirect URLs. Desactiva el registro abierto
   (Authentication → Providers → Email → "Allow new users to sign up"): el acceso es solo por invitación.
5. En Authentication → Emails → Templates pega las plantillas de `docs/correos/`: `magic-link.html` en
   "Magic Link" e `invitacion.html` en "Invite user". Usan `/auth/confirm?token_hash=…`, que funciona aunque el
   correo se abra en otro dispositivo (por ejemplo, Gmail en el celular), e incluyen el código de 6 dígitos.
6. Programa el vencimiento diario (Database → Cron): `select public.marcar_vencidos();` a las 12:00 UTC
   (06:00 en Ciudad de México).

### Actualizar el contenido normativo

```bash
# 1. Reemplaza docs/catalogo-nom031-v04.xlsx con la versión revisada por la especialista
npm run semilla:generar   # xlsx → seed/normas/nom031.json
npm run semilla:sql       # json → supabase/seed.sql
# 2. Ejecuta supabase/seed.sql en cada entorno
```

Solo los requisitos con Validación = "Validado" quedan publicables para los clientes.

### Crear el primer Super Administrador

1. En Supabase → Authentication → Users, invita al usuario por correo.
2. En el editor SQL:
   ```sql
   insert into public.membresias (usuario_id, rol, alcance_tipo)
   select id, 'super_admin', 'plataforma' from auth.users where email = 'correo@dominio.mx';
   ```

## Pruebas

```bash
npm test                  # Vitest: clasificación y aplicabilidad
npm run typecheck
npm run lint
PGURL=postgres://usuario:clave@localhost:5432 npm run test:bd   # esquema + RLS en un Postgres 16 local
```

`test:bd` crea una base temporal, aplica un simulador mínimo de Supabase (`supabase/tests/stub_supabase.sql`),
las migraciones y la semilla, y verifica: clasificación automática, recálculo de requisitos aplicables,
aislamiento entre empresas, que un Lector no suba ni descargue originales, que un auditor vencido no vea nada,
que quien sube no apruebe, que las versiones no se sobrescriban, que "No aplica" exija justificación y que la
bitácora sea inmutable.

## Despliegue

Vercel: importa el repositorio, configura las variables de entorno por ambiente y despliega. Sin pasos extra.

## Modelo de datos (resumen)

- **Catálogo** (igual para todos): `normas`, `carpetas`, `requisitos`, `actividades_riesgo`, `rol_permiso`.
- **Instancia** (por cliente, con `empresa_id` y `obra_id`): `organizaciones`, `empresas`, `obras`, `obra_norma`,
  `cumplimiento_requisito`, `documentos`, `documento_versiones`, `evidencia_requisito`, `aprobaciones`,
  `membresias`, `perfiles`.
- **Sistema**: `bitacora_auditoria` (solo inserción).
- % de cumplimiento = Cumple ÷ (aplicables − No aplica) × 100, en `v_cumplimiento_obra` y `v_cumplimiento_carpeta`.

El plan completo está en el documento "Plan de desarrollo — Plataforma de cumplimiento normativo".
