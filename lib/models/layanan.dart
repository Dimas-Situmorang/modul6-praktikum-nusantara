class Layanan {
  const Layanan(this.nama, this.bidang, this.dinas, this.jam, this.keterangan);
  final String nama, bidang, dinas, jam, keterangan;
}

const layananKota = <Layanan>[
  Layanan(
    'Izin Usaha Mikro',
    'Perizinan',
    'DPMPTSP',
    '08.00–15.00',
    'Pendampingan dan penerbitan izin usaha mikro.',
  ),
  Layanan(
    'Administrasi Kependudukan',
    'Perizinan',
    'Disdukcapil',
    '08.00–14.00',
    'Informasi dokumen kependudukan warga.',
  ),
  Layanan(
    'Izin Bangunan',
    'Perizinan',
    'Dinas PUPR',
    '08.00–15.00',
    'Konsultasi awal persetujuan bangunan.',
  ),
  Layanan(
    'Puskesmas Keliling',
    'Kesehatan',
    'Dinas Kesehatan',
    '07.00–13.00',
    'Jadwal layanan kesehatan keliling.',
  ),
  Layanan(
    'Posyandu Terdekat',
    'Kesehatan',
    'Dinas Kesehatan',
    '08.00–12.00',
    'Informasi jadwal posyandu kecamatan.',
  ),
  Layanan(
    'Ambulans Kota',
    'Kesehatan',
    'Dinas Kesehatan',
    '24 jam',
    'Kontak bantuan ambulans darurat.',
  ),
  Layanan(
    'Bus Kota',
    'Transportasi',
    'Dinas Perhubungan',
    '05.00–22.00',
    'Informasi rute dan jadwal bus kota.',
  ),
  Layanan(
    'Pengaduan Jalan',
    'Transportasi',
    'Dinas Perhubungan',
    '24 jam',
    'Laporkan gangguan fasilitas jalan.',
  ),
  Layanan(
    'Uji Kendaraan',
    'Transportasi',
    'Dinas Perhubungan',
    '08.00–14.00',
    'Pendaftaran pemeriksaan kendaraan.',
  ),
];
