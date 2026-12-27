class Profil {
  final String nama;
  final List<String> minat;

  Profil(this.nama, this.minat);

  String sapa() => 'Halo, $nama!';
}

void main() {
  // Objek 1 (contoh dari slide)
  final profil1 = Profil('Ardiansyah Fachrizqi P', ['Sistem Informasi', 'Machine Learning', 'UI/UX']);

  // Objek 2 (bisa kamu ganti dengan namamu / minatmu sendiri)
  final profil2 = Profil('An Nisaa Nurrahman', ['Web Development', 'Mobile Development', 'UI/UX Design', 'Cybersecurity']);

  // Mencetak sapaan dan minat untuk kedua profil
  for (final profil in [profil1, profil2]) {
    print(profil.sapa());
    print('Minat:');
    for (final item in profil.minat) {
      print('- $item');
    }
    print(''); // baris kosong pemisah
  }
}