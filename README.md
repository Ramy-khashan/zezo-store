# Zezo Store

E-commerce for perfumes, watches, accessories and clothing: Arabic/English customer app, REST API with real-time support chat, and an admin dashboard.

> Personal portfolio project by **Ramy Khashan** (Flutter · NestJS · Angular). Built to show a complete product: mobile app, REST API and admin dashboard.

## What's inside

| Part | Folder | Stack |
|---|---|---|
| Customer app | `mobile_flutter/` | Flutter · Bloc · go_router · Dio · Socket.IO |
| API | `backend_nestjs/` | NestJS · TypeORM · PostgreSQL · JWT · WebSockets |
| Admin dashboard | `admin_angular/` | Angular · signals |

## Features

- Catalog: categories, products with Arabic/English names, sale prices, stock, images, banners
- Cart and checkout with cash on delivery (card payments planned: Paymob / Stripe test mode)
- Orders with status flow: pending → confirmed → shipped → delivered
- Coupons (percent / fixed, expiry, usage limit)
- Custom requests: customers describe a product they want, admin replies with a quote
- Real-time support chat (Socket.IO) between customers and admins
- Admin dashboard: CRUD for everything, search, pagination, users and roles
- Arabic (RTL) and English

## Architecture

```mermaid
flowchart LR
  A[Flutter customer app] -->|REST + JWT| B[NestJS API]
  A -->|Socket.IO /support| B
  C[Angular admin] -->|REST + JWT| B
  C -.->|planned: chat inbox| B
  B --> D[(PostgreSQL)]
```

## Getting started

### 1. API (NestJS + PostgreSQL)

```bash
cd backend_nestjs
docker compose up -d          # PostgreSQL on :5432 (or use your own)
cp .env.example .env          # then change JWT_SECRET and ADMIN_PASSWORD
npm install
npm run start:dev             # http://localhost:3000/api/v1
npm run seed                  # optional: demo catalog, customers and orders
```

Swagger docs: http://localhost:3000/docs · The first admin is created from `ADMIN_EMAIL` / `ADMIN_PASSWORD`.
The seed adds 32 products in 4 categories, banners, coupons, 14 orders and a demo customer: `customer@example.com` / `Customer@123`.

### 2. Admin dashboard (Angular)

```bash
cd admin_angular
npm install
npm start                     # http://localhost:4200
```

Sign in with the admin account from the API `.env`. The API URL is in `src/environments/environment.ts`.

### 3. Customer app (Flutter)

```bash
cd mobile_flutter
./setup.sh                    # creates android/ios folders and adds packages
flutter run --dart-define=API_URL=http://10.0.2.2:3000/api/v1
```

`10.0.2.2` reaches your Mac from the Android emulator; use your Mac's LAN IP on a real phone.

## API resources

| Resource | Endpoint | Read | Create | Update / delete |
|---|---|---|---|---|
| Categories | `/api/v1/categories` | Public | Admin | Admin |
| Products | `/api/v1/products` | Public | Admin | Admin |
| Orders | `/api/v1/orders` | Signed-in users (own records only, admins see all) | Signed-in users | Admin |
| Coupons | `/api/v1/coupons` | Admin | Admin | Admin |
| Custom requests | `/api/v1/custom-requests` | Signed-in users (own records only, admins see all) | Signed-in users | Admin |
| Banners | `/api/v1/banners` | Public | Admin | Admin |

Plus `/api/v1/auth` (register, login, me) and `/api/v1/users` (admins).

## Roadmap

**Milestone 1 · Foundation (done in this scaffold)**
- [x] API: auth, roles, catalog, orders, coupons, custom requests, banners, support chat
- [x] Admin dashboard: login, overview, CRUD pages
- [x] Flutter: auth, 5 tabs, product grid, product details, cart, COD checkout, orders, support chat

**Milestone 2 · Store logic**
- [ ] Checkout endpoint that prices the cart on the server, applies coupons and decrements stock
- [ ] Order status changes send FCM push notifications
- [ ] Image upload (S3 / Cloudinary / Supabase Storage) instead of URLs
- [ ] Address book and shipping fees by city

**Milestone 3 · Payments & AI**
- [ ] Paymob or Stripe in test mode
- [ ] AI support assistant that answers product questions before handing over to a human
- [ ] Admin: sales charts and live chat inbox

**Milestone 4 · Polish**
- [ ] Figma design applied to every screen
- [ ] Tests for checkout and coupons
- [ ] Deploy API + dashboard, publish APK

## Portfolio checklist

- [ ] Figma design linked in `design_figma/README.md`
- [ ] Screenshots and demo video in `media/`
- [ ] Dashboard deployed (Vercel / Netlify / Firebase Hosting) and linked here
- [ ] API deployed (any Node host with a free tier) and linked here
- [ ] APK or Play internal-testing link
- [ ] Added to Upwork, Freelancer and Khamsat portfolios
