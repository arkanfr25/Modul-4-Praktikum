class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Mobil extends Kendaraan {
  void klakson() {
    print("Mobil membunyikan klakson: Tin tin!");
  }
}

class Pesawat extends Kendaraan {
  void terbang() {
    print("Pesawat sedang terbang di udara!");
  }
}

void main() {
  var k = Kendaraan();
  k.jalan();

  var m = Mobil();
  m.jalan();
  m.klakson();

  var p = Pesawat();
  p.jalan();
  p.terbang();
}
