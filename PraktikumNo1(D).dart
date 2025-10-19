class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Motor extends Kendaraan {
  @override
  void jalan() {
    print("Motor melaju di jalan raya");
  }

  void bunyiMesin() {
    print("Motor berbunyi: Brummm!!");
  }
}

class Pesawat extends Kendaraan {
  @override
  void jalan() {
    print("Pesawat sedang bergerak di landasan");
  }

  void terbang() {
    print("Pesawat terbang tinggi di langit!");
  }
}

void main() {
  var motor = Motor();
  motor.jalan();
  motor.bunyiMesin();

  var pesawat = Pesawat();
  pesawat.jalan();
  pesawat.terbang();
}
  