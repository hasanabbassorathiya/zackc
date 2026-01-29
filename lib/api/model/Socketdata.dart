
// ignore_for_file: file_names

class SocketData {
  SocketData({
    this.socketDataE,
    this.e,
    this.s,
    this.u,
    this.socketDataU,
    this.b,
    this.a,
    this.p,
    this.c,
    this.q
  });

  dynamic socketDataE;
  dynamic e;
  dynamic s;
  dynamic u;
  dynamic socketDataU;
  dynamic p;
  dynamic c;
  dynamic q;
  List<List<String>>? b;
  List<List<String>>? a;

  factory SocketData.fromJson(Map<String, dynamic> json) => SocketData(
      socketDataE: json["e"],
      e: json["E"],
      s: json["s"],
      u: json["U"],
      socketDataU: json["u"],
      b: List<List<String>>.from(json["b"].map((x) => List<String>.from(x.map((x) => x)))),
      a: List<List<String>>.from(json["a"].map((x) => List<String>.from(x.map((x) => x)))),
      p: json["P"],
      q: json["q"],
      c: json["c"]
  );

  Map<String, dynamic> toJson() => {
    "e": socketDataE,
    "E": e,
    "s": s,
    "U": u,
    "u": socketDataU,
    "b": List<dynamic>.from((b ?? []).map((x) => List<dynamic>.from(x.map((x) => x)))),
    "a": List<dynamic>.from((a ?? []).map((x) => x)),
    "P": p,
    "q": q,
    "c": c
  };
}

class SocketData24HrsTicker {
  SocketData24HrsTicker({
    this.socketDataE,
    this.e,
    this.s,
    this.u,
    this.socketDataU,
    this.p,
    this.c,
    this.q
  });

  dynamic socketDataE;
  dynamic e;
  dynamic s;
  dynamic u;
  dynamic socketDataU;
  dynamic p;
  dynamic c;
  dynamic q;

  factory SocketData24HrsTicker.fromJson(Map<String, dynamic> json) => SocketData24HrsTicker(
      socketDataE: json["e"],
      e: json["E"],
      s: json["s"],
      u: json["U"],
      socketDataU: json["u"],
      p: json["P"],
      q: json["q"],
      c: json["c"]
  );

  Map<String, dynamic> toJson() => {
    "e": socketDataE,
    "E": e,
    "s": s,
    "U": u,
    "u": socketDataU,
    "P": p,
    "q": q,
    "c": c
  };
}
