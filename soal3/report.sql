select
	p.nomor_sambungan
	p.nama as nama_pelanggan,
	pm.periode,
	t.biaya_pemakaian,
	t.total_tagihan,
	p.jumlah_bayar,
	sisa_tagihan,
	status_pembayaran
from pelanggan
