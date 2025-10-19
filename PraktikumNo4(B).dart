// Contoh lengkap: Asosiasi, Agregasi, Komposisi (Dart, dengan null-safety)
class Mahasiswa {
  String nama;
  Mahasiswa(this.nama);
}

class Universitas {
  // inisialisasi list agar tidak null
  List<Mahasiswa> daftarMhs = [];

  void tambahMhs(Mahasiswa m) {
    daftarMhs.add(m);
  }

  void tampilkanMahasiswa() {
    for (var m in daftarMhs) {
      print("Mahasiswa: ${m.nama}");
    }
  }
}

class Mesin {
  void nyalakanMesin() {
    print("Mesin mobil dinyalakan.");
  }
}

class Mobil {
  // Komposisi: Mobil "memiliki" Mesin yang dibuat di dalamnya
  Mesin mesin = Mesin();

  void nyalakan() {
    mesin.nyalakanMesin();
    print("Mobil berjalan...");
  }
}

class Dosen {
  String nama;
  Dosen(this.nama);
}

class Prodi {
  // Agregasi: Prodi menampung referensi Dosen yang dibuat di luar
  List<Dosen> dosenList = [];

  void tambahDosen(Dosen d) {
    dosenList.add(d);
  }

  void tampilkanDosen() {
    for (var d in dosenList) {
      print("Dosen: ${d.nama}");
    }
  }
}

void main() {
  // ===== ASOSIASI =====
  var m1 = Mahasiswa("Arkan");
  var m2 = Mahasiswa("Siti");

  var u1 = Universitas();
  u1.tambahMhs(m1);
  u1.tambahMhs(m2);

  print("=== ASOSIASI ===");
  u1.tampilkanMahasiswa();
  print("Setelah Universitas 'dihapus' (tidak dihapus di sini), Mahasiswa masih ada: ${m1.nama}\n");

  // ===== KOMPOSISI =====
  print("=== KOMPOSISI ===");
  var mobil = Mobil();
  mobil.nyalakan();
  print("Jika objek Mobil dihancurkan, Mesin di dalamnya juga hilang (karena dibuat di dalam Mobil).\n");

  // ===== AGREGASI =====
  print("=== AGREGASI ===");
  var d1 = Dosen("Pak Budi");
  var d2 = Dosen("Bu Ani");

  var prodi = Prodi();
  // dosen dibuat di luar Prodi lalu ditambahkan (agregasi)
  prodi.tambahDosen(d1);
  prodi.tambahDosen(d2);

  prodi.tampilkanDosen();
  print("Dosen tetap ada walau Prodi dihapus: ${d1.nama}\n");
}
