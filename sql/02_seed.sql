-- PropertyLink sample data (fictional accounts and listings)
-- Run after 01_schema.sql as a superuser (for example postgres):
-- triggers are disabled during the load and re-enabled at the end of each table.
-- Every demo account uses the password Demo@2026.

--
-- PostgreSQL database dump
--


-- Dumped from database version 16.15 (Debian 16.15-1.pgdg13+2)
-- Dumped by pg_dump version 16.15 (Debian 16.15-1.pgdg13+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

SET SESSION AUTHORIZATION DEFAULT;

ALTER TABLE public.roles DISABLE TRIGGER ALL;

INSERT INTO public.roles VALUES
	(1, 'owner', 'Owner', NULL, false, '2026-12-01 14:41:46.55+00'),
	(2, 'admin', 'Admin', NULL, false, '2026-12-01 14:41:46.559+00'),
	(3, 'seller', 'Seller', NULL, false, '2026-12-01 14:41:46.564+00'),
	(4, 'buyer', 'Buyer', NULL, false, '2026-12-01 14:41:46.569+00');


ALTER TABLE public.roles ENABLE TRIGGER ALL;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.users DISABLE TRIGGER ALL;

INSERT INTO public.users VALUES
	('177de916-5824-567c-8972-ee338ca930bb', 'seed.seller-002@propertylink.example.invalid', 'scrypt$5aba8d9d1a53e3fec06e06efee1440d3$cd43dec65756c09c73e23184ef261429a2af9437d1894d13f3beb8c79c96b49960e0a315661c31790b62b750a1805509f2e2f0dd6ed939d0de462c6a2fc7b1bc', 'Natthida', 'K.', '+66990000005', 'active', '2026-12-01 14:41:46.54+00', 'unverified', NULL, 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.859+00', '2026-12-01 14:41:46.537557+00', NULL, 3, '2026-12-01 14:41:46.537557+00', NULL),
	('3c860360-4187-5836-b9d2-2d4bc8d518e6', 'seed.seller-003@propertylink.example.invalid', 'scrypt$7336b588e75c997fdccacc1ef8f334ed$a05a57661efd25e9d96fa5d7be9d254da09db0b5d10bbe005fc8e77b8dca71d16502fc88e5a6ea12a0df17edeecfc09e4e8e807bcadcbe31dd8c92f808c3cf05', 'Prasit', 'M.', '+66990000006', 'active', '2026-12-01 14:41:46.54+00', 'unverified', NULL, 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.9+00', '2026-12-01 14:41:46.537557+00', NULL, 3, '2026-12-01 14:41:46.537557+00', NULL),
	('92386df8-ba9d-5318-a5b4-7ca0334db632', 'seed.seller-004@propertylink.example.invalid', 'scrypt$da5b5482204cfc0679d13e176c874c4e$2344d58a20bdde41f67a4ed9315737ee086f272dde164bdee35c9b907e1917a7e9ac3c36f149ecb1d600a5910f75ef67d402e32b3f0ce3b3c4e3e0c0f23624f3', 'Woranat', 'S.', '+66990000007', 'active', '2026-12-01 14:41:46.54+00', 'unverified', NULL, 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.942+00', '2026-12-01 14:41:46.537557+00', NULL, 3, '2026-12-01 14:41:46.537557+00', NULL),
	('e2364745-a033-5ee0-a63f-d2eb323e3d3b', 'seed.seller-005@propertylink.example.invalid', 'scrypt$f371d7610a5e45a257e0a88c0959b8d9$56b66a13b1127b87e9c943bf32007c6e4eca54c091c494390a868e621fbbff9b8343980e75e32d44dab1d7172b3ae7dff937b5544ca5ba837116bef3cc9bcf20', 'Kittipong', 'Realty', '+66990000008', 'active', '2026-12-01 14:41:46.54+00', 'unverified', NULL, 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.985+00', '2026-12-01 14:41:46.537557+00', NULL, 3, '2026-12-01 14:41:46.537557+00', NULL),
	('e5b4899c-9762-553f-abeb-734c3732d355', 'seed.buyer-002@propertylink.example.invalid', 'scrypt$474eb6f1b34f5768629da848ee88fccc$dabcd567f5351fa73df8e618b33efeffe8a2ca546ee02029d8089014660404f2888f9a0161b2ca896722f6b165d8eb51f9cebd57d6192307cee1be5bf05e5a17', 'Kanya', 'Siriporn', '+66990000009', 'active', '2026-12-01 14:41:46.54+00', 'unverified', NULL, 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:47.025+00', '2026-12-01 14:41:46.537557+00', NULL, 4, '2026-12-01 14:41:46.537557+00', NULL),
	('ead77eef-b300-5505-b551-daf9af69d706', 'seed.buyer-003@propertylink.example.invalid', 'scrypt$5a9420141ea81e31c353931882c5c8c0$68a47ef15add086e88c8bbd8fc2e4ac29c91abce904577a07b3314411a1f70d9bacac6d57c0c0ebf52eacbefc6afe46dad1a7a1658902f4dafbe90eb0e91757d', 'Thanakorn', 'Wut', '+66990000010', 'active', '2026-12-01 14:41:46.54+00', 'unverified', NULL, 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:47.067+00', '2026-12-01 14:41:46.537557+00', NULL, 4, '2026-12-01 14:41:46.537557+00', NULL),
	('18781e97-982e-5ae3-b322-093a095f01da', 'seed.owner-001@propertylink.example.invalid', '$argon2id$v=19$m=19456,t=2,p=1$9w/L6K0cHBWpFjsO6YKYPQ$u7goxP4HkPK/Wt6pCyoZRAileMwd5fSjDCG/zy15668', 'Wichai', 'Propertylink', '+66990000001', 'active', '2026-12-01 14:41:46.54+00', 'unverified', '2026-12-01 14:42:03.581+00', 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.685+00', '2026-12-01 14:42:03.595811+00', NULL, 1, '2026-12-01 14:41:46.537557+00', NULL),
	('ffbf51ff-98ed-5887-8b5d-85ced70e0745', 'seed.admin-001@propertylink.example.invalid', '$argon2id$v=19$m=19456,t=2,p=1$5YFfXPgI3h/hhehwg78Nsg$o6a875CSWlXX0NzX1cd7Ht/01GmEmBg2OJnbWOf/2Mg', 'Narin', 'Khumkaew', '+66990000002', 'active', '2026-12-01 14:41:46.54+00', 'unverified', '2026-12-01 14:42:03.736+00', 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.735+00', '2026-12-01 14:42:03.75047+00', NULL, 2, '2026-12-01 14:41:46.537557+00', NULL),
	('f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 'seed.seller-001@propertylink.example.invalid', '$argon2id$v=19$m=19456,t=2,p=1$7SNnyq1Vznpz7OIdDShi8g$xvZwcdwRk7WKhNRa85yP1wxihSLnnGsgJY9Nuz1dhro', 'Somchai', 'Property', '+66990000004', 'active', '2026-12-01 14:41:46.54+00', 'unverified', '2026-12-01 14:42:03.869+00', 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.817+00', '2026-12-01 14:42:03.883985+00', NULL, 3, '2026-12-01 14:41:46.537557+00', NULL),
	('a863be73-51e3-5a04-a89c-3129601365e6', 'seed.buyer-001@propertylink.example.invalid', '$argon2id$v=19$m=19456,t=2,p=1$FNBw6Be/JiHF2FfnO9hxZA$hvzuqpUT4inZQAWOwUBtAVocPslh5m3mf8/j+V2xB+I', 'Araya', 'Thongchai', '+66990000003', 'active', '2026-12-01 14:41:46.54+00', 'unverified', '2026-12-01 14:42:04.016+00', 1, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.778+00', '2026-12-01 14:42:04.031575+00', NULL, 4, '2026-12-01 14:41:46.537557+00', NULL);


ALTER TABLE public.users ENABLE TRIGGER ALL;

--
-- Data for Name: admin_applications; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.admin_applications DISABLE TRIGGER ALL;



ALTER TABLE public.admin_applications ENABLE TRIGGER ALL;

--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.audit_logs DISABLE TRIGGER ALL;



ALTER TABLE public.audit_logs ENABLE TRIGGER ALL;

--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.categories DISABLE TRIGGER ALL;

INSERT INTO public.categories VALUES
	(2, 'condo', 'Condominium', 'condo', 0, true, '2026-12-01 14:41:46.623+00'),
	(3, 'townhouse', 'Townhouse', 'townhouse', 0, true, '2026-12-01 14:41:46.63+00'),
	(4, 'land', 'Land', 'land', 0, true, '2026-12-01 14:41:46.634+00'),
	(5, 'commercial', 'Commercial Building', 'commercial', 0, true, '2026-12-01 14:41:46.638+00'),
	(1, 'house', 'Single house', 'house', 0, true, '2026-12-01 14:41:46.619+00');


ALTER TABLE public.categories ENABLE TRIGGER ALL;

--
-- Data for Name: locations; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.locations DISABLE TRIGGER ALL;

INSERT INTO public.locations VALUES
	(231141751527353, NULL, 'district', 'Bang Na, Bangkok', '2026-12-01 14:41:47.076+00', NULL),
	(95886662638724, NULL, 'district', 'Asoke, Bangkok', '2026-12-01 14:41:47.106+00', NULL),
	(79186685037240, NULL, 'district', 'Phra Khanong, Bangkok', '2026-12-01 14:41:47.122+00', NULL),
	(269496993405235, NULL, 'district', 'Chiang Mai', '2026-12-01 14:41:47.138+00', NULL),
	(252165675479933, NULL, 'district', 'Rangsit, Pathum Thani', '2026-12-01 14:41:47.155+00', NULL),
	(201669913539612, NULL, 'district', 'Huai Khwang, Bangkok', '2026-12-01 14:41:47.17+00', NULL),
	(273570090074553, NULL, 'district', 'Nonthaburi', '2026-12-01 14:41:47.186+00', NULL),
	(274882685151519, NULL, 'district', 'Bang Kapi, Bangkok', '2026-12-01 14:41:47.201+00', NULL),
	(158723498002824, NULL, 'district', 'Lat Krabang, Bangkok', '2026-12-01 14:41:47.218+00', NULL),
	(40843291426463, NULL, 'district', 'Charoen Nakhon, Bangkok', '2026-12-01 14:41:47.236+00', NULL),
	(56621761919829, NULL, 'district', 'Watthana, Bangkok', '2026-12-01 14:41:47.25+00', NULL);


ALTER TABLE public.locations ENABLE TRIGGER ALL;

--
-- Data for Name: listings; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.listings DISABLE TRIGGER ALL;

INSERT INTO public.listings VALUES
	('47f4f7f8-2ba2-5745-859b-23ad117587df', 'SEED-PROP-2026-000001', 'f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 1, 231141751527353, 'Modern Family House', 'seed-prop-001', 'Spacious 4-bedroom family home in the heart of Bang Na with modern amenities, private garden, and covered parking. Recently renovated kitchen and master bathroom. Located near international schools and expressway access.', 12500000.00, 320.00, 250.00, 4, 3, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-01 08:00:00+00', NULL, NULL, '2026-12-01 14:41:47.082+00', '2026-12-01 14:41:46.537557+00', '099-000-0103', 'somchai@example.com', '@somchaiprop', NULL, 0, '10260'),
	('0437d488-5948-5e75-8df5-204a34d38d82', 'SEED-PROP-2026-000002', '177de916-5824-567c-8972-ee338ca930bb', 2, 95886662638724, 'Luxury City Condominium', 'seed-prop-002', 'High-floor city-view condominium in prime Asoke location. Walking distance to BTS Asok and MRT Sukhumvit. Fully furnished with designer kitchen, built-in wardrobes, and floor-to-ceiling windows.', 8900000.00, NULL, 78.00, 2, 2, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-03 09:00:00+00', NULL, NULL, '2026-12-01 14:41:47.11+00', '2026-12-01 14:41:46.537557+00', '099-000-0105', 'natthida.k@example.com', '@natthidak', NULL, 0, '10110'),
	('72f7d8ff-6b8c-5046-95de-ac3226d27516', 'SEED-PROP-2026-000003', '3c860360-4187-5836-b9d2-2d4bc8d518e6', 3, 79186685037240, 'Townhouse Near BTS', 'seed-prop-003', 'Well-maintained 3-story townhouse just 5 minutes walk from BTS Phra Khanong. Open-plan ground floor, 3 bedrooms upstairs, private rooftop terrace. Recently painted and new flooring throughout.', 6800000.00, 60.00, 160.00, 3, 3, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-05 11:00:00+00', NULL, NULL, '2026-12-01 14:41:47.126+00', '2026-12-01 14:41:46.537557+00', '099-000-0101', 'prasit.m@example.com', '@prasitm', NULL, 0, '10110'),
	('e181f396-67d8-5cd6-8649-e7c4f1cc6c7d', 'SEED-PROP-2026-000004', '92386df8-ba9d-5318-a5b4-7ca0334db632', 4, 269496993405235, 'Land with Mountain View', 'seed-prop-004', 'Prime land plot in Mae Rim, Chiang Mai with stunning mountain and valley views. Flat terrain suitable for construction. Accessible via paved road. Utilities available at boundary.', 4500000.00, 800.00, NULL, NULL, NULL, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-07 08:30:00+00', NULL, NULL, '2026-12-01 14:41:47.143+00', '2026-12-01 14:41:46.537557+00', '099-000-0102', 'woranat.s@example.com', '@woranats', NULL, 0, '50180'),
	('d8237a96-5857-54ad-bda9-3b21a1adb86d', 'SEED-PROP-2026-000005', 'e2364745-a033-5ee0-a63f-d2eb323e3d3b', 1, 252165675479933, 'Modern House with Garden', 'seed-prop-005', 'Beautiful 3-bedroom single-storey house with large tropical garden and private pool. Located in a quiet gated community in Rangsit. Easy access to Don Mueang Airport and Northpark Golf Club.', 7900000.00, 400.00, 220.00, 3, 3, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-08 10:00:00+00', NULL, NULL, '2026-12-01 14:41:47.159+00', '2026-12-01 14:41:46.537557+00', '099-000-0104', 'info@realty.example.com', '@kittipong', NULL, 0, '12120'),
	('1095d511-2023-530a-8d59-1edd8f2df184', 'SEED-PROP-2026-000006', 'f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 2, 201669913539612, 'City View Condominium', 'seed-prop-006', 'Compact and efficient 1-bedroom unit on the 18th floor with panoramic city views. Located in Huai Khwang, convenient for MRT access. Pet-friendly building with rooftop garden and co-working space.', 5900000.00, NULL, 42.00, 1, 1, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-10 09:00:00+00', NULL, NULL, '2026-12-01 14:41:47.174+00', '2026-12-01 14:41:46.537557+00', '099-000-0103', 'somchai@example.com', '@somchaiprop', NULL, 0, '10310'),
	('e91681af-5ec6-5e23-a6f2-a1536d3bbafc', 'SEED-PROP-2026-000007', '177de916-5824-567c-8972-ee338ca930bb', 3, 273570090074553, 'Modern Townhouse', 'seed-prop-007', 'Contemporary 3-bedroom townhouse in a new development in Nonthaburi. Close to The Crystal shopping mall and expressway. Smart home system, solar panels, and EV charging point included.', 5400000.00, 80.00, 145.00, 3, 2, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-11 08:00:00+00', NULL, NULL, '2026-12-01 14:41:47.19+00', '2026-12-01 14:41:46.537557+00', '099-000-0105', 'natthida.k@example.com', '@natthidak', NULL, 0, '11110'),
	('ea40c471-c6e8-5be4-a3fc-591502b0ab2f', 'SEED-PROP-2026-000008', '3c860360-4187-5836-b9d2-2d4bc8d518e6', 5, 274882685151519, 'Commercial Building', 'seed-prop-008', '4-storey commercial building on a main road in Bang Kapi. Ground floor retail space, upper floors suitable for office or residential conversion. High foot traffic location near Ramkhamhaeng University.', 15800000.00, 75.00, 300.00, NULL, NULL, 'PENDING', NULL, '2026-12-01 14:41:46.54+00', NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-01 14:41:47.204+00', '2026-12-01 14:41:46.537557+00', '099-000-0101', 'prasit.m@example.com', '@prasitm', NULL, 0, '10240'),
	('7f053eed-fe6c-5492-b5a8-1a3e840da08e', 'SEED-PROP-2026-000009', '92386df8-ba9d-5318-a5b4-7ca0334db632', 1, 158723498002824, 'Garden Residence', 'seed-prop-009', 'Elegant 4-bedroom residence with expansive landscaped garden and private swimming pool. Situated in a prestigious gated estate in Lat Krabang, near Suvarnabhumi Airport.', 9200000.00, 500.00, 240.00, 4, 3, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-09 07:00:00+00', NULL, NULL, '2026-12-01 14:41:47.222+00', '2026-12-01 14:41:46.537557+00', '099-000-0102', 'woranat.s@example.com', '@woranats', NULL, 0, '10520'),
	('542a5c00-03f0-5925-85fb-6f08418f33f7', 'SEED-PROP-2026-000010', 'e2364745-a033-5ee0-a63f-d2eb323e3d3b', 2, 40843291426463, 'Riverside Condominium', 'seed-prop-010', 'Stunning riverside condominium with unobstructed Chao Phraya River views. Premium finishes throughout, private balcony, and access to resort-style facilities. Easy access to ICONSIAM.', 11500000.00, NULL, 85.00, 2, 2, 'APPROVED', NULL, '2026-12-01 14:41:46.54+00', '2026-12-01 14:41:46.54+00', NULL, NULL, '2026-09-06 10:00:00+00', NULL, NULL, '2026-12-01 14:41:47.239+00', '2026-12-01 14:41:46.537557+00', '099-000-0104', 'info@realty.example.com', '@kittipong', NULL, 0, '10600'),
	('9f47415b-fe47-59af-9f9a-fe6acb4955e3', 'SEED-PROP-2026-000011', 'f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 2, 56621761919829, 'Asoke Sky Residence', 'seed-prop-011', 'Bright 1-bedroom high-floor condominium in Asoke business district, steps from BTS Asok and MRT Sukhumvit. Ready-to-review demo listing waiting for admin moderation.', 4950000.00, NULL, 42.00, 1, 1, 'PENDING', NULL, '2026-12-01 14:41:46.54+00', NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-01 14:41:47.254+00', '2026-12-01 14:41:46.537557+00', '099-000-0105', 'somchai@example.com', '@somchai', NULL, 0, '10110');


ALTER TABLE public.listings ENABLE TRIGGER ALL;

--
-- Data for Name: contact_history; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.contact_history DISABLE TRIGGER ALL;

INSERT INTO public.contact_history VALUES
	('2dc5850e-ba94-4bc6-8fb3-b34521fbf861', 'a863be73-51e3-5a04-a89c-3129601365e6', '47f4f7f8-2ba2-5745-859b-23ad117587df', 'inquiry_sent', '2026-12-01 14:41:46.537557+00'),
	('d5e6a687-4f0d-4740-af26-b81faed70a04', 'a863be73-51e3-5a04-a89c-3129601365e6', '0437d488-5948-5e75-8df5-204a34d38d82', 'inquiry_sent', '2026-12-01 14:41:46.537557+00'),
	('2245c2f2-668e-401c-bed6-1110ca28c0ba', 'e5b4899c-9762-553f-abeb-734c3732d355', '0437d488-5948-5e75-8df5-204a34d38d82', 'inquiry_sent', '2026-12-01 14:41:46.537557+00'),
	('4ff0b729-8420-4da3-960d-4fe8ba50d467', 'ead77eef-b300-5505-b551-daf9af69d706', '542a5c00-03f0-5925-85fb-6f08418f33f7', 'inquiry_sent', '2026-12-01 14:41:46.537557+00');


ALTER TABLE public.contact_history ENABLE TRIGGER ALL;

--
-- Data for Name: favorites; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.favorites DISABLE TRIGGER ALL;

INSERT INTO public.favorites VALUES
	('a863be73-51e3-5a04-a89c-3129601365e6', '47f4f7f8-2ba2-5745-859b-23ad117587df', '2026-12-01 14:41:47.3+00'),
	('e5b4899c-9762-553f-abeb-734c3732d355', '0437d488-5948-5e75-8df5-204a34d38d82', '2026-12-01 14:41:47.308+00');


ALTER TABLE public.favorites ENABLE TRIGGER ALL;

--
-- Data for Name: inquiries; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.inquiries DISABLE TRIGGER ALL;

INSERT INTO public.inquiries VALUES
	('2cf626d5-6b34-50b3-a381-9eb7fce71d49', '47f4f7f8-2ba2-5745-859b-23ad117587df', 'a863be73-51e3-5a04-a89c-3129601365e6', 'f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 'Hello, I am very interested in this property. Could we arrange a viewing this weekend?', 'PENDING', NULL, NULL, NULL, '2026-09-13 10:30:00+00'),
	('11613305-6e36-5fca-b784-90ecb3d3d738', '0437d488-5948-5e75-8df5-204a34d38d82', 'a863be73-51e3-5a04-a89c-3129601365e6', '177de916-5824-567c-8972-ee338ca930bb', 'I am very interested in this condominium. Is it still available? Would love to arrange a viewing.', 'REPLIED', NULL, NULL, NULL, '2026-09-10 09:00:00+00'),
	('fadfe204-1d4c-52fa-b4d6-2ace80c77c7e', '0437d488-5948-5e75-8df5-204a34d38d82', 'e5b4899c-9762-553f-abeb-734c3732d355', '177de916-5824-567c-8972-ee338ca930bb', 'Is the price negotiable? I would like to discuss further.', 'READ', NULL, NULL, NULL, '2026-09-12 15:00:00+00'),
	('67fd9cd8-3922-52e2-8f15-b9cb71dda47b', '542a5c00-03f0-5925-85fb-6f08418f33f7', 'ead77eef-b300-5505-b551-daf9af69d706', 'e2364745-a033-5ee0-a63f-d2eb323e3d3b', 'I am relocating from overseas. Can this be leased with an option to buy?', 'REPLIED', NULL, NULL, NULL, '2026-09-11 09:00:00+00');


ALTER TABLE public.inquiries ENABLE TRIGGER ALL;

--
-- Data for Name: inquiry_messages; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.inquiry_messages DISABLE TRIGGER ALL;



ALTER TABLE public.inquiry_messages ENABLE TRIGGER ALL;

--
-- Data for Name: listing_images; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.listing_images DISABLE TRIGGER ALL;

INSERT INTO public.listing_images VALUES
	('b02c2bba-5523-56db-b417-5c28f3085c8a', '47f4f7f8-2ba2-5745-859b-23ad117587df', 'seed/prop-001/0', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.089+00'),
	('e63875b5-ad7c-5a44-8070-03c7e549e755', '47f4f7f8-2ba2-5745-859b-23ad117587df', 'seed/prop-001/1', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.093+00'),
	('27fb0b47-4f4b-5eec-915a-4a12ad61d32c', '47f4f7f8-2ba2-5745-859b-23ad117587df', 'seed/prop-001/2', 'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.095+00'),
	('d4c7243e-2ed1-54df-be79-adc4d97756bb', '47f4f7f8-2ba2-5745-859b-23ad117587df', 'seed/prop-001/3', 'https://images.unsplash.com/photo-1600573472592-401b489a3cdc?w=1200&h=800&fit=crop&auto=format', false, 3, '2026-12-01 14:41:47.097+00'),
	('9ba015a7-c2eb-5b0e-8eed-922b293a0855', '0437d488-5948-5e75-8df5-204a34d38d82', 'seed/prop-002/0', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.113+00'),
	('9878d027-b1c6-5e8c-8d69-146c4c58c31a', '0437d488-5948-5e75-8df5-204a34d38d82', 'seed/prop-002/1', 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.115+00'),
	('bde17e71-bce3-5aa7-8d95-9a59128817e0', '0437d488-5948-5e75-8df5-204a34d38d82', 'seed/prop-002/2', 'https://images.unsplash.com/photo-1554995207-c18c203602cb?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.117+00'),
	('eb4bbdce-4da9-525e-94e1-28ecf577b015', '72f7d8ff-6b8c-5046-95de-ac3226d27516', 'seed/prop-003/0', 'https://images.unsplash.com/photo-1605276374104-dee2a0ed3cd6?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.129+00'),
	('8de144c6-f14b-58d3-b0cc-ad9e8d77f7aa', '72f7d8ff-6b8c-5046-95de-ac3226d27516', 'seed/prop-003/1', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.131+00'),
	('551023ec-d460-5444-b1a4-655c8df9cc09', '72f7d8ff-6b8c-5046-95de-ac3226d27516', 'seed/prop-003/2', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.132+00'),
	('3acc1561-e812-5327-be34-814f031061cc', 'e181f396-67d8-5cd6-8649-e7c4f1cc6c7d', 'seed/prop-004/0', 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.146+00'),
	('6a4c9c55-2e80-5ab7-990b-be47f5fd8069', 'e181f396-67d8-5cd6-8649-e7c4f1cc6c7d', 'seed/prop-004/1', 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.148+00'),
	('e90e36a9-30ca-5daa-8578-c2984b147ca6', 'e181f396-67d8-5cd6-8649-e7c4f1cc6c7d', 'seed/prop-004/2', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.149+00'),
	('57f2dcb0-aaab-5d09-97ec-3de2b87065ee', 'd8237a96-5857-54ad-bda9-3b21a1adb86d', 'seed/prop-005/0', 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.162+00'),
	('904fe683-58c7-562d-978c-1ac3e47a89a9', 'd8237a96-5857-54ad-bda9-3b21a1adb86d', 'seed/prop-005/1', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.164+00'),
	('d43d161e-ddbb-598b-a586-f84ccc14d4e0', 'd8237a96-5857-54ad-bda9-3b21a1adb86d', 'seed/prop-005/2', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.165+00'),
	('7d512b45-8651-549b-9c5f-ad6fcce0f13b', '1095d511-2023-530a-8d59-1edd8f2df184', 'seed/prop-006/0', 'https://images.unsplash.com/photo-1554995207-c18c203602cb?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.177+00'),
	('5eb5cac5-7af7-560d-9084-4e4e2a033be2', '1095d511-2023-530a-8d59-1edd8f2df184', 'seed/prop-006/1', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.179+00'),
	('f5451fc0-160c-56aa-87ad-ee028e211c38', '1095d511-2023-530a-8d59-1edd8f2df184', 'seed/prop-006/2', 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.18+00'),
	('de937b82-7575-564f-8c5a-a42f140f8233', 'e91681af-5ec6-5e23-a6f2-a1536d3bbafc', 'seed/prop-007/0', 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.192+00'),
	('cf1a8cd4-3877-5126-9fa5-2c05e9a428a8', 'e91681af-5ec6-5e23-a6f2-a1536d3bbafc', 'seed/prop-007/1', 'https://images.unsplash.com/photo-1605276374104-dee2a0ed3cd6?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.194+00'),
	('fce64966-faeb-5d39-8db1-d50c99a92bce', 'e91681af-5ec6-5e23-a6f2-a1536d3bbafc', 'seed/prop-007/2', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.195+00'),
	('4b5ca2fa-d352-5680-82f1-d5a347476da7', 'ea40c471-c6e8-5be4-a3fc-591502b0ab2f', 'seed/prop-008/0', 'https://images.unsplash.com/photo-1486325212027-8081e485255e?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.207+00'),
	('fe6e853e-b2e3-5938-b06a-cacb10f610eb', 'ea40c471-c6e8-5be4-a3fc-591502b0ab2f', 'seed/prop-008/1', 'https://images.unsplash.com/photo-1497366216548-37526070297c?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.209+00'),
	('c949e92c-fdf7-5afe-b173-bd0095837970', 'ea40c471-c6e8-5be4-a3fc-591502b0ab2f', 'seed/prop-008/2', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.211+00'),
	('fd58b300-5552-555f-9460-c16239827b43', '7f053eed-fe6c-5492-b5a8-1a3e840da08e', 'seed/prop-009/0', 'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.225+00'),
	('20712ce6-f2fa-5375-99aa-cbaf753d9068', '7f053eed-fe6c-5492-b5a8-1a3e840da08e', 'seed/prop-009/1', 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.228+00'),
	('a17b19c9-9e9b-5315-a6b9-cbfd87932f74', '7f053eed-fe6c-5492-b5a8-1a3e840da08e', 'seed/prop-009/2', 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.229+00'),
	('cf174b42-8f22-5402-88fc-3a5d4d1a9af0', '542a5c00-03f0-5925-85fb-6f08418f33f7', 'seed/prop-010/0', 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.241+00'),
	('f9728454-1885-54df-9cb0-4f49bdb18883', '542a5c00-03f0-5925-85fb-6f08418f33f7', 'seed/prop-010/1', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.243+00'),
	('fba23db7-8598-52e9-b2f2-36cdbc6b566f', '542a5c00-03f0-5925-85fb-6f08418f33f7', 'seed/prop-010/2', 'https://images.unsplash.com/photo-1554995207-c18c203602cb?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.244+00'),
	('bdff6c05-9332-5a87-b974-548627a3e972', '9f47415b-fe47-59af-9f9a-fe6acb4955e3', 'seed/prop-011/0', 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=1200&h=800&fit=crop&auto=format', true, 0, '2026-12-01 14:41:47.257+00'),
	('8a654ac0-90da-5e8b-a2c4-9140b59067eb', '9f47415b-fe47-59af-9f9a-fe6acb4955e3', 'seed/prop-011/1', 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=1200&h=800&fit=crop&auto=format', false, 1, '2026-12-01 14:41:47.259+00'),
	('c3526d26-402c-509f-af13-32ce91017b21', '9f47415b-fe47-59af-9f9a-fe6acb4955e3', 'seed/prop-011/2', 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=1200&h=800&fit=crop&auto=format', false, 2, '2026-12-01 14:41:47.261+00');


ALTER TABLE public.listing_images ENABLE TRIGGER ALL;

--
-- Data for Name: listing_status_history; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.listing_status_history DISABLE TRIGGER ALL;

INSERT INTO public.listing_status_history VALUES
	(1, '47f4f7f8-2ba2-5745-859b-23ad117587df', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(2, '0437d488-5948-5e75-8df5-204a34d38d82', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(3, '72f7d8ff-6b8c-5046-95de-ac3226d27516', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(4, 'e181f396-67d8-5cd6-8649-e7c4f1cc6c7d', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(5, 'd8237a96-5857-54ad-bda9-3b21a1adb86d', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(6, '1095d511-2023-530a-8d59-1edd8f2df184', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(7, 'e91681af-5ec6-5e23-a6f2-a1536d3bbafc', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(8, 'ea40c471-c6e8-5be4-a3fc-591502b0ab2f', 'DRAFT', 'PENDING', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(9, '7f053eed-fe6c-5492-b5a8-1a3e840da08e', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(10, '542a5c00-03f0-5925-85fb-6f08418f33f7', 'DRAFT', 'APPROVED', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00'),
	(11, '9f47415b-fe47-59af-9f9a-fe6acb4955e3', 'DRAFT', 'PENDING', '18781e97-982e-5ae3-b322-093a095f01da', NULL, '2026-12-01 14:41:46.537557+00');


ALTER TABLE public.listing_status_history ENABLE TRIGGER ALL;

--
-- Data for Name: moderation_actions; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.moderation_actions DISABLE TRIGGER ALL;



ALTER TABLE public.moderation_actions ENABLE TRIGGER ALL;

--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.notifications DISABLE TRIGGER ALL;

INSERT INTO public.notifications VALUES
	('5bf7821e-5441-4955-8b05-89a165a5c0f2', 'f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 'new_inquiry', 'New inquiry received', 'Hello, I am very interested in this property. Could we arrange a viewing this weekend?', '{"inquiry_id": "2cf626d5-6b34-50b3-a381-9eb7fce71d49", "listing_id": "47f4f7f8-2ba2-5745-859b-23ad117587df"}', false, NULL, '2026-12-01 14:41:46.537557+00'),
	('f232a7a0-30c7-4277-b4e2-09d24db34290', '177de916-5824-567c-8972-ee338ca930bb', 'new_inquiry', 'New inquiry received', 'I am very interested in this condominium. Is it still available? Would love to arrange a viewing.', '{"inquiry_id": "11613305-6e36-5fca-b784-90ecb3d3d738", "listing_id": "0437d488-5948-5e75-8df5-204a34d38d82"}', false, NULL, '2026-12-01 14:41:46.537557+00'),
	('0fdb7ad2-b6df-45ff-9d63-4949fb5b0a83', '177de916-5824-567c-8972-ee338ca930bb', 'new_inquiry', 'New inquiry received', 'Is the price negotiable? I would like to discuss further.', '{"inquiry_id": "fadfe204-1d4c-52fa-b4d6-2ace80c77c7e", "listing_id": "0437d488-5948-5e75-8df5-204a34d38d82"}', false, NULL, '2026-12-01 14:41:46.537557+00'),
	('4ef415fd-5a41-4060-b84f-2f2366759cb2', 'e2364745-a033-5ee0-a63f-d2eb323e3d3b', 'new_inquiry', 'New inquiry received', 'I am relocating from overseas. Can this be leased with an option to buy?', '{"inquiry_id": "67fd9cd8-3922-52e2-8f15-b9cb71dda47b", "listing_id": "542a5c00-03f0-5925-85fb-6f08418f33f7"}', false, NULL, '2026-12-01 14:41:46.537557+00'),
	('ab5aa099-62a2-522d-b260-2f8588f854ac', 'f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 'listing_approved', 'Listing Approved', 'Your listing "Modern Family House" has been approved and is now live.', NULL, false, NULL, '2026-09-01 08:00:00+00'),
	('5a63fc50-ecef-5a18-a24e-783cc510de07', 'f5f8d6d3-26bd-5fa7-bfa7-a00a4e7268d2', 'listing_approved', 'Listing Approved', 'Your listing "City View Condominium" has been approved and is now live.', NULL, true, NULL, '2026-09-10 09:00:00+00');


ALTER TABLE public.notifications ENABLE TRIGGER ALL;

--
-- Data for Name: otp_verifications; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.otp_verifications DISABLE TRIGGER ALL;



ALTER TABLE public.otp_verifications ENABLE TRIGGER ALL;

--
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.permissions DISABLE TRIGGER ALL;

INSERT INTO public.permissions VALUES
	(1, 'listing.approve', 'listing', NULL, '2026-12-01 14:41:46.572+00'),
	(2, 'listing.reject', 'listing', NULL, '2026-12-01 14:41:46.59+00'),
	(3, 'listing.request_revision', 'listing', NULL, '2026-12-01 14:41:46.602+00'),
	(4, 'listing.hide', 'listing', NULL, '2026-12-01 14:41:46.612+00');


ALTER TABLE public.permissions ENABLE TRIGGER ALL;

--
-- Data for Name: phone_reveals; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.phone_reveals DISABLE TRIGGER ALL;



ALTER TABLE public.phone_reveals ENABLE TRIGGER ALL;

--
-- Data for Name: role_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.role_permissions DISABLE TRIGGER ALL;

INSERT INTO public.role_permissions VALUES
	(1, 1, '2026-12-01 14:41:46.579+00'),
	(2, 1, '2026-12-01 14:41:46.587+00'),
	(1, 2, '2026-12-01 14:41:46.594+00'),
	(2, 2, '2026-12-01 14:41:46.598+00'),
	(1, 3, '2026-12-01 14:41:46.605+00'),
	(2, 3, '2026-12-01 14:41:46.608+00'),
	(1, 4, '2026-12-01 14:41:46.616+00');


ALTER TABLE public.role_permissions ENABLE TRIGGER ALL;

--
-- Data for Name: user_consents; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.user_consents DISABLE TRIGGER ALL;



ALTER TABLE public.user_consents ENABLE TRIGGER ALL;

--
-- Data for Name: user_settings; Type: TABLE DATA; Schema: public; Owner: -
--

ALTER TABLE public.user_settings DISABLE TRIGGER ALL;



ALTER TABLE public.user_settings ENABLE TRIGGER ALL;

--
-- Name: audit_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.audit_logs_id_seq', 1, false);


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categories_id_seq', 5, true);


--
-- Name: listing_status_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.listing_status_history_id_seq', 11, true);


--
-- Name: locations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.locations_id_seq', 1, false);


--
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.permissions_id_seq', 4, true);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 4, true);


--
-- PostgreSQL database dump complete
--


