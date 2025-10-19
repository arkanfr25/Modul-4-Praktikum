class RekeningBank {
  double _saldo = 0;

  void setor(double jumlah) {
    if (jumlah > 0) {
      _saldo += jumlah;
      print("Setor berhasil: Rp$jumlah");
    } else {
      print("Jumlah setor harus lebih dari 0!");
    }
  }

  void tarik(double jumlah) {
    if (jumlah <= 0) {
      print("Jumlah tarik harus lebih dari 0!");
    } else if (_saldo >= jumlah) {
      _saldo -= jumlah;
      print("Tarik berhasil: Rp$jumlah");
    } else {
      print("Saldo tidak cukup!");
    }
  }

  double get saldo => _saldo;
}

void main() {
  var r = RekeningBank();

  r.setor(1000);   // valid
  r.setor(-500);   // tidak valid
  print("Saldo: Rp${r.saldo}");

  r.tarik(200);    // valid
  r.tarik(1000);   // saldo tidak cukup
  print("Saldo akhir: Rp${r.saldo}");
}
