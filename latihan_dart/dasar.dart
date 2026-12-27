// Fungsi dengan nilai balik (dari slide 16)
String buatSapaan(String nama) {
  return 'Halo, $nama!';
}

void main() {
  // 1. Output konsol (dari slide 10)
  print('Halo, Nara!');

  // 2. Variabel dan konstanta (dari slide 11)
  var kunjungan = 0;
  final dibuka = DateTime.now();
  const namaApp = 'Profil';
  print('App: $namaApp | Kunjungan: $kunjungan | Dibuka: $dibuka');

  // 3. Tipe data untuk profil (dari slide 12)
  int semester = 3;
  double tinggi = 1.67;
  String nama = 'An Nisaa Nurrahman';
  bool aktif = true;
  dynamic contoh = semester;
  print('Nama: $nama, Semester: $semester, Tinggi: $tinggi, Aktif: $aktif, Contoh: $contoh');

  // 4. Operator aritmetika dan logika (dari slide 13)
  final lolos = (6 % 4 == 0) && !false;
  print('Lolos kuis operator: $lolos'); // true

  // 5. List, Map, dan Set (dari slide 14)
  final minat = ['UI/UX', 'Mobile Development', 'Software Engineering', 'Cybersecurity', 'Web Development'];
  final data = {'nama': 'An Nisaa Nurrahman', 'semester': 5, 'aktif': true};
  final unik = {'UI/UX', 'Mobile Development', 'Cybersecurity', 'Web Development'};
  print('List minat: $minat');
  print('Map data: $data');
  print('Set unik: $unik'); // {UI/UX, Mobile Development}

  // 6. Percabangan dan perulangan (dari slide 15)
  void cekStatus(bool cekstatus) {
    if (cekstatus) {
      print('Status: Aktif');
    } else {
      print('Status: Nonaktif');
    }
  }

  for (var i = 1; i <= 3; i++) {
    print('Perulangan ke-$i');
  }

  // 7. Memanggil fungsi buatSapaan (dari slide 16)
  print(buatSapaan('Ardiansyah Fachrizqi P'));
  print(buatSapaan('An Nisaa Nurrahman'));
}