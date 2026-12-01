# คู่มือการติดตั้งและใช้งาน PropertyLink

PropertyLink เป็นเว็บไซต์ประกาศซื้อขายและเช่าอสังหาริมทรัพย์ ใช้ฐานข้อมูล PostgreSQL
คู่มือนี้อธิบายวิธีรันทั้งเว็บไซต์และฐานข้อมูลบนเครื่องของผู้ใช้ (localhost) พร้อมบัญชีทดลองใช้งานทุกบทบาท

---

## สารบัญ

1. [ภาพรวม](#1-ภาพรวม)
2. [สิ่งที่ต้องเตรียม](#2-สิ่งที่ต้องเตรียม)
3. [ดาวน์โหลดโปรเจกต์](#3-ดาวน์โหลดโปรเจกต์)
4. [วิธีที่ 1: รันด้วย Docker](#4-วิธีที่-1-รันด้วย-docker)
5. [วิธีที่ 2: รันด้วย Node.js และ PostgreSQL](#5-วิธีที่-2-รันด้วย-nodejs-และ-postgresql)
6. [บัญชีทดลองใช้งาน](#6-บัญชีทดลองใช้งาน)
7. [ฐานข้อมูล](#7-ฐานข้อมูล)
8. [ติดตั้งเฉพาะฐานข้อมูลด้วย pgAdmin](#8-ติดตั้งเฉพาะฐานข้อมูลด้วย-pgadmin)
9. [การหยุด รีเซ็ต และลบ](#9-การหยุด-รีเซ็ต-และลบ)
10. [การแก้ปัญหาเบื้องต้น](#10-การแก้ปัญหาเบื้องต้น)

---

## 1. ภาพรวม

| รายการ | รายละเอียด |
|---|---|
| เว็บไซต์ | Next.js 15, React 19, TypeScript, Tailwind CSS |
| ฐานข้อมูล | PostgreSQL 16 ผ่าน Prisma ORM |
| ที่อยู่เว็บ | <http://localhost:3000> |
| ชื่อฐานข้อมูล | `propertylink_db` (21 ตาราง) |
| ข้อมูลตัวอย่าง | ผู้ใช้ 10 บัญชี, ประกาศ 11 รายการ, รูปภาพ 34 รูป |

โครงสร้างโปรเจกต์

| ตำแหน่ง | หน้าที่ |
|---|---|
| `src/app/` | หน้าเว็บและ API |
| `src/components/` | ส่วนประกอบหน้าจอ |
| `src/lib/` | การเชื่อมต่อฐานข้อมูล การยืนยันตัวตน และฟังก์ชันกลาง |
| `prisma/schema.prisma` | โครงสร้างฐานข้อมูลในรูปแบบ Prisma |
| `prisma/migrations/` | migration 29 ชุดที่สร้างฐานข้อมูลจริง |
| `scripts/seed-db.cjs` | สคริปต์เพิ่มข้อมูลตัวอย่าง |
| `sql/` | โครงสร้างและข้อมูลตัวอย่างในรูปแบบ SQL ล้วน (ดู[หัวข้อ 8](#8-ติดตั้งเฉพาะฐานข้อมูลด้วย-pgadmin)) |
| `compose.yaml`, `Dockerfile` | ตั้งค่าสำหรับรันด้วย Docker |

---

## 2. สิ่งที่ต้องเตรียม

เลือก **วิธีใดวิธีหนึ่ง**

| | วิธีที่ 1: Docker (แนะนำ) | วิธีที่ 2: Node.js + PostgreSQL |
|---|---|---|
| โปรแกรมที่ต้องมี | [Docker Desktop](https://www.docker.com/products/docker-desktop/) | [Node.js 22](https://nodejs.org/) และ [PostgreSQL 16](https://www.postgresql.org/download/) |
| จำนวนคำสั่ง | 1 คำสั่ง | ตั้งค่าไฟล์ `.env` แล้วรัน 4 คำสั่ง |
| ฐานข้อมูล | สร้างให้อัตโนมัติ | ใช้ PostgreSQL ที่ติดตั้งในเครื่อง |

ทั้งสองวิธีต้องต่ออินเทอร์เน็ตตอนติดตั้ง และรูปภาพประกาศตัวอย่างโหลดจาก images.unsplash.com

---

## 3. ดาวน์โหลดโปรเจกต์

**แบบที่ 1: ใช้ Git**

```bash
git clone https://github.com/xhm-stk/propertylink-database.git
cd propertylink-database
```

**แบบที่ 2: ไม่ใช้ Git**

1. เปิดหน้า repository บน GitHub
2. กดปุ่ม **Code** → **Download ZIP**
3. แตกไฟล์ ZIP แล้วเปิดโฟลเดอร์ที่ได้

---

## 4. วิธีที่ 1: รันด้วย Docker

**ขั้นที่ 1** เปิดโปรแกรม Docker Desktop รอจนสถานะขึ้นว่า Engine running

**ขั้นที่ 2** เปิด PowerShell (Windows) หรือ Terminal (macOS/Linux) ที่โฟลเดอร์โปรเจกต์ แล้วพิมพ์

```bash
docker compose up -d --build --wait
```

คำสั่งนี้จะทำงานตามลำดับ

1. สร้างฐานข้อมูล PostgreSQL 16
2. ติดตั้ง dependency และ build เว็บไซต์
3. รัน migration สร้างตารางทั้ง 21 ตาราง
4. เพิ่มข้อมูลตัวอย่างและบัญชีทดลองใช้งาน
5. เปิดเว็บไซต์

ครั้งแรกใช้เวลาหลายนาทีเพราะต้องดาวน์โหลดและ build ครั้งต่อไปจะเร็วขึ้น
เมื่อเสร็จจะแสดง `Container ...-web-1 Healthy`

**ขั้นที่ 3** เปิดเบราว์เซอร์ไปที่ <http://localhost:3000>

**ขั้นที่ 4** ล็อกอินด้วยบัญชีใน[หัวข้อ 6](#6-บัญชีทดลองใช้งาน)

---

## 5. วิธีที่ 2: รันด้วย Node.js และ PostgreSQL

### 5.1 สร้างฐานข้อมูล

เปิด pgAdmin → คลิกขวา **Databases** → **Query Tool** แล้วรัน

```sql
CREATE DATABASE propertylink_db ENCODING 'UTF8' TEMPLATE template0;
```

ชื่อฐานข้อมูลต้องเป็น `propertylink_db` เพราะสคริปต์ข้อมูลตัวอย่างจะทำงานกับฐานข้อมูลชื่อนี้เท่านั้น

### 5.2 ตั้งค่าไฟล์ `.env`

1. คัดลอกไฟล์ตัวอย่าง

   ```powershell
   # Windows (PowerShell)
   Copy-Item .env.example .env
   ```

   ```bash
   # macOS / Linux
   cp .env.example .env
   ```

2. เปิดไฟล์ `.env` แล้วแก้ 2 บรรทัด

| บรรทัด | ใส่ค่า |
|---|---|
| `DATABASE_URL` | เปลี่ยน `YOUR_PASSWORD` เป็นรหัสผ่านของผู้ใช้ `postgres` ที่ตั้งตอนติดตั้ง PostgreSQL |
| `AUTH_SECRET` | ผลลัพธ์จากคำสั่งด้านล่าง (ตัวอักษร 64 ตัว) |

```bash
node -e "console.log(require('node:crypto').randomBytes(32).toString('hex'))"
```

### 5.3 ติดตั้งและเปิดเว็บไซต์

รันทีละคำสั่งที่โฟลเดอร์โปรเจกต์

```bash
npm ci
npm run db:migrate
npm run seed
npm run dev
```

| คำสั่ง | หน้าที่ | ผลที่ควรเห็น |
|---|---|---|
| `npm ci` | ติดตั้ง dependency | `added ... packages` |
| `npm run db:migrate` | สร้างตารางทั้งหมด | `All migrations have been successfully applied.` |
| `npm run seed` | เพิ่มข้อมูลตัวอย่างและบัญชีทดลอง | `"seed": "PASS"` |
| `npm run dev` | เปิดเว็บไซต์ | `Local: http://localhost:3000` |

เปิด <http://localhost:3000> แล้วล็อกอินด้วยบัญชีใน[หัวข้อ 6](#6-บัญชีทดลองใช้งาน)
กด `Ctrl + C` ในหน้าต่างคำสั่งเพื่อปิดเว็บไซต์

> Windows: ถ้า PowerShell แจ้งว่า `running scripts is disabled` ให้ใช้ `npm.cmd` แทน `npm` ทุกคำสั่ง

---

## 6. บัญชีทดลองใช้งาน

ทุกบัญชีใช้รหัสผ่าน **`Demo@2026`**

| บทบาท | อีเมล | หน้าหลัก |
|---|---|---|
| Owner (เจ้าของระบบ) | `seed.owner-001@propertylink.example.invalid` | <http://localhost:3000/owner> |
| Admin (ผู้ตรวจประกาศ) | `seed.admin-001@propertylink.example.invalid` | <http://localhost:3000/admin> |
| Seller (ผู้ขาย) | `seed.seller-001@propertylink.example.invalid` | <http://localhost:3000/seller> |
| Buyer (ผู้ซื้อ) | `seed.buyer-001@propertylink.example.invalid` | <http://localhost:3000/buyer> |

- มีผู้ขายเพิ่มอีก 4 บัญชี (`seed.seller-002` ถึง `seed.seller-005`) และผู้ซื้อเพิ่มอีก 2 บัญชี (`seed.buyer-002`, `seed.buyer-003`) ใช้โดเมนและรหัสผ่านเดียวกัน
- มีประกาศรอตรวจ 2 รายการ ล็อกอินเป็น Admin เพื่อทดลองอนุมัติหรือปฏิเสธได้
- สมัครบัญชีใหม่ได้จากปุ่ม **สมัครสมาชิก** ระบบไม่ส่ง SMS จริง รหัส OTP จะแสดงบนหน้าจอ
- ข้อมูลทั้งหมดเป็นข้อมูลสมมติ รหัสผ่านนี้ใช้ได้เฉพาะบนเครื่องที่รันโปรเจกต์

---

## 7. ฐานข้อมูล

### 7.1 เชื่อมต่อด้วย pgAdmin หรือ DBeaver

| ค่า | วิธีที่ 1 (Docker) | วิธีที่ 2 (Node.js) |
|---|---|---|
| Host | `localhost` | `localhost` |
| Port | `5433` | `5432` |
| Database | `propertylink_db` | `propertylink_db` |
| Username | `postgres` | `postgres` |
| Password | `postgres` | รหัสผ่านที่ตั้งตอนติดตั้ง PostgreSQL |

Docker ใช้ port `5433` เพื่อไม่ให้ชนกับ PostgreSQL ที่อาจติดตั้งไว้ในเครื่องแล้ว

การเพิ่มเซิร์ฟเวอร์ใน pgAdmin: คลิกขวา **Servers** → **Register** → **Server** → ตั้งชื่อในแท็บ General → ใส่ค่าด้านบนในแท็บ Connection → **Save**

เข้าด้วย psql ของ Docker ได้ทันทีด้วยคำสั่ง

```bash
docker compose exec db psql -U postgres -d propertylink_db
```

### 7.2 รายชื่อตาราง

| กลุ่ม | ตาราง |
|---|---|
| ผู้ใช้ สิทธิ์ และความยินยอม (8) | `users`, `user_settings`, `roles`, `permissions`, `role_permissions`, `user_consents`, `otp_verifications`, `admin_applications` |
| ประกาศและการตรวจสอบ (6) | `listings`, `categories`, `locations`, `listing_images`, `listing_status_history`, `moderation_actions` |
| การติดต่อและบันทึกกิจกรรม (7) | `inquiries`, `inquiry_messages`, `favorites`, `contact_history`, `phone_reveals`, `notifications`, `audit_logs` |

วิธีที่ 1 และ 2 มีตาราง `_prisma_migrations` เพิ่มอีก 1 ตาราง ใช้บันทึกว่ารัน migration ใดไปแล้ว

### 7.3 กฎสำคัญของฐานข้อมูล

- **ผู้ใช้ 1 บัญชีมีได้ 1 role** เก็บเป็น foreign key `users.role_id` อ้างถึง `roles.id`
- **Trigger** ทำงานอัตโนมัติ เช่น
  - อัปเดต `updated_at` เมื่อแก้ไขข้อมูล
  - บันทึกลง `listing_status_history` เมื่อสถานะประกาศเปลี่ยน
  - สร้าง `notifications` แจ้งผู้ขายเมื่อมี inquiry ใหม่
- **Row-level security** เปิดใช้ 5 ตาราง (`inquiries`, `audit_logs`, `user_consents`, `user_settings`, `admin_applications`) และมีผลกับ role `propertylink_app` ซึ่งใช้ตอน deploy จริง
  บนเครื่อง local เว็บเชื่อมต่อด้วย `postgres` ซึ่งเป็น superuser จึงเห็นข้อมูลทุกแถว

### 7.4 ตรวจข้อมูล

```sql
SELECT 'users' AS table_name, count(*) FROM users
UNION ALL SELECT 'listings', count(*) FROM listings
UNION ALL SELECT 'listing_images', count(*) FROM listing_images
UNION ALL SELECT 'categories', count(*) FROM categories
UNION ALL SELECT 'locations', count(*) FROM locations
UNION ALL SELECT 'inquiries', count(*) FROM inquiries;
```

| table_name | count |
|---|---:|
| users | 10 |
| listings | 11 |
| listing_images | 34 |
| categories | 5 |
| locations | 11 |
| inquiries | 4 |

ตัวอย่างการ JOIN แสดงประกาศพร้อมประเภทและทำเล

```sql
SELECT l.title, c.name AS category, loc.name AS location, l.price, l.status
FROM listings l
JOIN categories c   ON c.id = l.category_id
JOIN locations  loc ON loc.id = l.location_id
ORDER BY l.price DESC;
```

ตัวเลขจะเปลี่ยนตามการใช้งานบนเว็บ เช่น เมื่อสมัครบัญชีหรือลงประกาศใหม่

---

## 8. ติดตั้งเฉพาะฐานข้อมูลด้วย pgAdmin

ใช้เมื่อต้องการศึกษาฐานข้อมูลอย่างเดียวโดยไม่รันเว็บไซต์ ไฟล์ใน `sql/` สร้างด้วย `pg_dump` จากฐานข้อมูลที่ผ่านขั้นตอนใน[หัวข้อ 5](#5-วิธีที่-2-รันด้วย-nodejs-และ-postgresql)

| ไฟล์ | เนื้อหา |
|---|---|
| `sql/01_schema.sql` | ตาราง, constraint, index, function, trigger, RLS policy, GRANT |
| `sql/02_seed.sql` | ข้อมูลตัวอย่างชุดเดียวกับเว็บไซต์ |

1. สร้างฐานข้อมูลด้วยคำสั่งใน[หัวข้อ 5.1](#51-สร้างฐานข้อมูล) ถ้ามี `propertylink_db` จากวิธีที่ 2 อยู่แล้ว ให้ตั้งชื่ออื่น เช่น `propertylink_sql`
2. คลิกที่ฐานข้อมูลนั้น แล้วเปิด **Tools** → **Query Tool**
3. กด **Open File** เลือก `sql/01_schema.sql` แล้วกด **Execute** (F5) รอจนขึ้น `Query returned successfully`
4. กด **Open File** เลือก `sql/02_seed.sql` แล้วกด **Execute** รอจนขึ้น `Query returned successfully`
5. ตรวจผลด้วย query ใน[หัวข้อ 7.4](#74-ตรวจข้อมูล) และจำนวนตารางต้องเป็น 21

```sql
SELECT count(*) AS tables FROM pg_tables WHERE schemaname = 'public';
```

ต้องรัน `01_schema.sql` ก่อน `02_seed.sql` เสมอ และรันด้วยผู้ใช้ `postgres`

---

## 9. การหยุด รีเซ็ต และลบ

**วิธีที่ 1 (Docker)**

| ต้องการ | คำสั่ง |
|---|---|
| หยุดชั่วคราว (ข้อมูลยังอยู่) | `docker compose stop` |
| เปิดใช้งานอีกครั้ง | `docker compose start` |
| ลบข้อมูลทั้งหมดแล้วเริ่มใหม่ | `docker compose down -v` แล้ว `docker compose up -d --build --wait` |

**วิธีที่ 2 (Node.js)**

- หยุดเว็บไซต์ด้วย `Ctrl + C`
- รีเซ็ตฐานข้อมูล: เปิด Query Tool บนฐานข้อมูล `postgres` แล้วรัน `DROP DATABASE propertylink_db WITH (FORCE);` จากนั้นทำหัวข้อ 5.1 และ 5.3 ใหม่

---

## 10. การแก้ปัญหาเบื้องต้น

| อาการ | สาเหตุ | วิธีแก้ |
|---|---|---|
| `port is already allocated` หรือ `address already in use` | โปรแกรมอื่นใช้ port 3000 หรือ 5433 อยู่ | เปลี่ยน port ตามคำสั่งด้านล่างตาราง |
| `Cannot connect to the Docker daemon` | Docker Desktop ยังไม่เปิด | เปิด Docker Desktop รอจนขึ้น Engine running แล้วรันใหม่ |
| `running scripts is disabled on this system` | PowerShell บล็อกสคริปต์ของ npm | ใช้ `npm.cmd` แทน `npm` |
| `Authentication failed against database server` | รหัสผ่านใน `DATABASE_URL` ไม่ถูกต้อง | แก้รหัสผ่านในไฟล์ `.env` |
| `Seed requires propertylink_db` | ฐานข้อมูลไม่ได้ชื่อ `propertylink_db` | สร้างฐานข้อมูลชื่อนี้ตามหัวข้อ 5.1 แล้วแก้ `DATABASE_URL` |
| ล็อกอินแล้วขึ้นข้อผิดพลาดของระบบ | ยังไม่ได้ตั้ง `AUTH_SECRET` หรือสั้นเกินไป | สร้างค่าใหม่ตามหัวข้อ 5.2 แล้วรัน `npm run dev` ใหม่ |
| ล็อกอินบัญชีทดลองไม่ได้ (วิธีที่ 2) | รัน seed ก่อนตั้ง `SEED_PASSWORD` | ตรวจว่า `.env` มี `SEED_PASSWORD=Demo@2026` แล้วรัน `npm run seed` อีกครั้ง |
| `has no equivalent in encoding "WIN874"` | สร้างฐานข้อมูลผ่านเมนูบน Windows ภาษาไทย | ลบฐานข้อมูลแล้วสร้างใหม่ด้วยคำสั่งในหัวข้อ 5.1 |
| `already exists` ตอนรัน `01_schema.sql` | รันซ้ำบนฐานข้อมูลเดิม | ลบฐานข้อมูลแล้วติดตั้งใหม่ |
| `permission denied` ตอนรัน `02_seed.sql` | ไม่ได้รันด้วยผู้ใช้ `postgres` | เชื่อมต่อด้วย `postgres` แล้วรันใหม่ |

**เปลี่ยน port ของ Docker** (ตัวอย่างนี้ใช้เว็บที่ port 3001 และฐานข้อมูลที่ 5434)

```powershell
# Windows (PowerShell)
$env:WEB_PORT=3001; $env:POSTGRES_PORT=5434; docker compose up -d --build --wait
```

```bash
# macOS / Linux
WEB_PORT=3001 POSTGRES_PORT=5434 docker compose up -d --build --wait
```

จากนั้นเปิดเว็บที่ <http://localhost:3001>

ทดสอบการใช้งานแล้วบน Google Chrome
