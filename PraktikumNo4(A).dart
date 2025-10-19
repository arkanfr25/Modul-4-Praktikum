class Mahasiswa {
  String nama;
  Mahasiswa(this.nama);
}

class Universitas {
  List<Mahasiswa> daftarMhs = [];

  void tambahMhs(Mahasiswa m) {
    daftarMhs.add(m);
  }
}

class Mesin {
  void nyalakanMesin() {
    print("Mesin mobil dinyalakan.");
  }
}

class Mobil {
  Mesin mesin = Mesin(); // Komposisi

  void nyalakan() {
    mesin.nyalakanMesin();
    print("Mobil berjalan...");
  }
}

void main() {
  // ===== ASOSIASI =====
  var m1 = Mahasiswa("Arkan");
  var u1 = Universitas();
  u1.tambahMhs(m1);
  print("Setelah Universitas ditutup, Mahasiswa tetap ada.\n");

  // ===== KOMPOSISI =====
  var mobil = Mobil();
  mobil.nyalakan();

  print("Jika Mobil dihancurkan, Mesin di dalamnya juga ikut hilang (komposisi).\n");

  print("Nama Mahasiswa: ${m1.nama}");
}
