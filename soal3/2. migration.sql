create type status_enum as enum ('active', 'inactive', 'suspend');
create type pembayaran_enum as enum ('cash', 'qris', 'transfer_bank');

create table if not exists pelanggan (
	id bigint generated always as identity primary key,
	nomor_sambungan int not null unique,
	nama varchar(100) not null,
	alamat varchar(200) not null,
	status status_enum not null default 'active'
);

create table if not exists pencatatan_meter (
	id bigint generated always as identity primary key,
	pelanggan_id bigint references pelanggan(id),
	periode date not null,
	tanggal_pencatatan date not null,
	meter_awal int not null,
	meter_akhir int not null,

	constraint meter_awal_must_be_positive check (meter_awal >= 0),
	constraint meter_akhir_must_be_positive check (meter_akhir >= 0),
	constraint meter_akhir_greater_than_meter_awal check (meter_akhir >= meter_awal)
);

create table if not exists tagihan (
	id bigint generated always as identity primary key,
	pencatatan_meter_id bigint references pencatatan_meter(id),
	biaya_pemakaian int not null default 0,
	biaya_administrasi decimal(6, 2) not null default 10000,
	total_tagihan decimal(10, 2) not null default 0,

	constraint unique_tagihan unique (id, pencatatan_meter_id)
);

create table if not exists pembayaran (
	id bigint generated always as identity primary key,
	tagihan_id bigint references tagihan(id),
	tanggal_bayar date not null,
	jumlah_pembayaran decimal(10, 2) not null,
	metode_pembayaran pembayaran_enum not null default 'cash',

	constraint unique_pembayaran unique (id, tagihan_id)
);
