const biaya_admin = 10000
const harga_awal = 3000
const limit_harga_progresif = 10
const harga_progresif = 5000

function hitungTarif(meter_awal = 0, meter_akhir = 0) {
	if (meter_awal > meter_akhir) {
		console.log('Data meter tidak valid')
		return
	}

	const pemakaian_air = meter_akhir - meter_awal

	let tagihan = 0

	if (pemakaian_air > limit_harga_progresif) {
		tagihan += limit_harga_progresif * harga_awal
		tagihan += (pemakaian_air - limit_harga_progresif) * harga_progresif
	} else {
		tagihan += pemakaian_air * harga_awal
	}

	const tagihan_akhir = tagihan + biaya_admin

	console.log("Pemakaian:", pemakaian_air, "m^3")
	console.log("Biaya pemakaian: Rp", tagihan)
	console.log("Total tagihan: Rp", tagihan_akhir)
}

hitungTarif(120, 128)
hitungTarif(200, 215)
hitungTarif(80, 78)
hitungTarif(100, 100)
hitungTarif(null, 10)

