-- liquibase formatted sql

-- changeset Ondrej:1776864385231-1
CREATE TABLE polozka_zakazky (polozka_id bigint IDENTITY (1, 1) NOT NULL, zakazka_id bigint NOT NULL, typ varchar(20) NOT NULL, kod varchar(40), nazev varchar(300) NOT NULL, mnozstvi numeric(12, 3) CONSTRAINT DF__polozka_z__mnozs__59FA5E80 DEFAULT 1 NOT NULL, mj varchar(10) CONSTRAINT DF__polozka_zaka__mj__5AEE82B9 DEFAULT 'ks' NOT NULL, jednotkova_cena numeric(12, 2) NOT NULL, sleva_pct numeric(5, 2) CONSTRAINT DF__polozka_z__sleva__5BE2A6F2 DEFAULT 0 NOT NULL, vat_rate numeric(5, 2) CONSTRAINT DF__polozka_z__vat_r__5CD6CB2B DEFAULT 21.00 NOT NULL, CONSTRAINT PK__polozka___8830327193245749 PRIMARY KEY (polozka_id));

-- changeset Ondrej:1776864385231-2
CREATE TABLE faktura (faktura_id bigint IDENTITY (1, 1) NOT NULL, zakazka_id bigint NOT NULL, dodavatel_id bigint NOT NULL, cislo_faktury varchar(30) NOT NULL, datum_vystaveni date NOT NULL, datum_zdan_pln date, datum_splatnosti date, konstantni_symb varchar(10), hs_objednavka varchar(30), zpusob_uhrady varchar(50), mena char(3) CONSTRAINT DF__faktura__mena__5535A963 DEFAULT 'CZK' NOT NULL, poznamka varchar(MAX), CONSTRAINT PK__faktura__4296851AF2606DB8 PRIMARY KEY (faktura_id));

-- changeset Ondrej:1776864385231-3
CREATE TABLE zakazka (zakazka_id bigint IDENTITY (1, 1) NOT NULL, vozidlo_id bigint NOT NULL, cislo_zakazky varchar(30) NOT NULL, datum_prijeti date NOT NULL, datum_ukonceni date, km_stav int, predmet varchar(300), poznamka varchar(MAX), sleva_pct_prace numeric(5, 2) CONSTRAINT DF__zakazka__sleva_p__4CA06362 DEFAULT 0, CONSTRAINT PK__zakazka__5AC46D20254219EF PRIMARY KEY (zakazka_id));

-- changeset Ondrej:1776864385231-4
CREATE TABLE diagnosticky_kod (kod_id bigint IDENTITY (1, 1) NOT NULL, diagnostika_id bigint NOT NULL, kod varchar(20) NOT NULL, popis varchar(300) NOT NULL, stav varchar(50), CONSTRAINT PK__diagnost__8F1B785F903C8F6A PRIMARY KEY (kod_id));

-- changeset Ondrej:1776864385231-5
CREATE TABLE diagnostika (diagnostika_id bigint IDENTITY (1, 1) NOT NULL, zakazka_id bigint NOT NULL, datum_cas datetime2 NOT NULL, system_nazev varchar(200), jednotka varchar(200), jednotka_kod varchar(50), confidentiality varchar(50), CONSTRAINT PK__diagnost__3D844BA82517C899 PRIMARY KEY (diagnostika_id));

-- changeset Ondrej:1776864385231-6
CREATE TABLE platba (platba_id bigint IDENTITY (1, 1) NOT NULL, faktura_id bigint NOT NULL, datum_platby date NOT NULL, castka numeric(12, 2) NOT NULL, metoda varchar(50), variabilni_symb varchar(30), CONSTRAINT PK__platba__093F35BFA559E6A3 PRIMARY KEY (platba_id));

-- changeset Ondrej:1776864385231-7
CREATE TABLE vozidlo (vozidlo_id bigint IDENTITY (1, 1) NOT NULL, zakaznik_id bigint NOT NULL, znacka varchar(60), model varchar(60), varianta varchar(60), rok int, vin varchar(30), spz varchar(20), motor varchar(80), vykon_kw int, CONSTRAINT PK__vozidlo__8F98848A2823808B PRIMARY KEY (vozidlo_id));

-- changeset Ondrej:1776864385231-8
CREATE TABLE dodavatel (dodavatel_id bigint IDENTITY (1, 1) NOT NULL, nazev varchar(200) NOT NULL, adresa varchar(300), ico varchar(20), dic varchar(20), banka varchar(120), ucet varchar(50), iban varchar(50), bic varchar(20), telefon varchar(50), CONSTRAINT PK__dodavate__5F931A711C80B745 PRIMARY KEY (dodavatel_id));

-- changeset Ondrej:1776864385231-9
CREATE TABLE zakaznik (zakaznik_id bigint IDENTITY (1, 1) NOT NULL, jmeno varchar(200) NOT NULL, adresa varchar(300), ico varchar(20), dic varchar(20), email varchar(120), telefon varchar(50), CONSTRAINT PK__zakaznik__E1536114734D6773 PRIMARY KEY (zakaznik_id));

-- changeset Ondrej:1776864385231-10
ALTER TABLE faktura ADD CONSTRAINT UQ__faktura__26566A2D6110E865 UNIQUE (cislo_faktury);

-- changeset Ondrej:1776864385231-11
ALTER TABLE faktura ADD CONSTRAINT UQ__faktura__5AC46D2130D4C4EB UNIQUE (zakazka_id);

-- changeset Ondrej:1776864385231-12
ALTER TABLE zakazka ADD CONSTRAINT UQ__zakazka__071E6CC5C99A15DC UNIQUE (cislo_zakazky);

-- changeset Ondrej:1776864385231-13
ALTER TABLE diagnostika ADD CONSTRAINT FK__diagnosti__zakaz__628FA481 FOREIGN KEY (zakazka_id) REFERENCES zakazka (zakazka_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

-- changeset Ondrej:1776864385231-14
ALTER TABLE platba ADD CONSTRAINT FK__platba__faktura___5FB337D6 FOREIGN KEY (faktura_id) REFERENCES faktura (faktura_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

-- changeset Ondrej:1776864385231-15
ALTER TABLE vozidlo ADD CONSTRAINT UQ__vozidlo__DDB00C66F05532F5 UNIQUE (vin);

-- changeset Ondrej:1776864385231-16
ALTER TABLE polozka_zakazky ADD CONSTRAINT FK__polozka_z__zakaz__5812160E FOREIGN KEY (zakazka_id) REFERENCES zakazka (zakazka_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

-- changeset Ondrej:1776864385231-17
ALTER TABLE faktura ADD CONSTRAINT FK__faktura__dodavat__5441852A FOREIGN KEY (dodavatel_id) REFERENCES dodavatel (dodavatel_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

-- changeset Ondrej:1776864385231-18
ALTER TABLE faktura ADD CONSTRAINT FK__faktura__zakazka__534D60F1 FOREIGN KEY (zakazka_id) REFERENCES zakazka (zakazka_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

-- changeset Ondrej:1776864385231-19
ALTER TABLE zakazka ADD CONSTRAINT FK__zakazka__vozidlo__4BAC3F29 FOREIGN KEY (vozidlo_id) REFERENCES vozidlo (vozidlo_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

-- changeset Ondrej:1776864385231-20
ALTER TABLE diagnosticky_kod ADD CONSTRAINT FK__diagnosti__diagn__656C112C FOREIGN KEY (diagnostika_id) REFERENCES diagnostika (diagnostika_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

-- changeset Ondrej:1776864385231-21
ALTER TABLE vozidlo ADD CONSTRAINT FK__vozidlo__zakazni__47DBAE45 FOREIGN KEY (zakaznik_id) REFERENCES zakaznik (zakaznik_id) ON UPDATE NO ACTION ON DELETE NO ACTION;

