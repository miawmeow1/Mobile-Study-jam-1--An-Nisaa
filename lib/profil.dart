import 'halo.dart';

class Profil {
  final String nama;
  final String programStudi;
  final int semester;
  final List<String> minat;

  const Profil({
    required this.nama,
    required this.programStudi,
    required this.semester,
    required this.minat,
  });

  String sapa() => buatSapaan(nama.split('').first);
}

const profilUtama = Profil(
  nama: 'An Nisaa Nurrahman',
  programStudi: 'Teknik Informatika',
  semester: 5,
  minat: ['Mobile Development', 'Web Development', 'UI/UX Design'],
);