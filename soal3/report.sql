select
	p.nomor_sambungan
	p.nama as nama_pelanggan,
	pm.periode,
	t.biaya_pemakaian,
	t.total_tagihan,
	b.jumlah_bayar,
	sisa_tagihan,
	status_pembayaran
from
	pelanggan p
inner join
	pencatatan_meter pm on pm.pelanggan_id = p.id
inner join
	tagihan t on t.pencatatan_meter_id = pm.id
inner join
	pembayaran b on b.tagihan_id = t.id;
