import 'dart:ffi';

class Resposta {
  bool status;
  String msg;
  String? log;

  Resposta({
    this.status = true,
    this.msg = 'Operação realizada!',
    this.log
  });
}
