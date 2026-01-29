// To parse this JSON data, do
//
//     final tickerSocket = tickerSocketFromJson(jsonString);

import 'dart:convert';

TickerSocket tickerSocketFromJson(String str) => TickerSocket.fromJson(json.decode(str));

String tickerSocketToJson(TickerSocket data) => json.encode(data.toJson());

class TickerSocket {
  String? tickerSocketE;
  int? e;
  String? s;
  String? tickerSocketP;
  String? p;
  String? w;
  String? x;
  String? tickerSocketC;
  String? q;
  String? tickerSocketB;
  String? b;
  String? tickerSocketA;
  String? a;
  String? tickerSocketO;
  String? h;
  String? tickerSocketL;
  String? v;
  String? tickerSocketQ;
  int? o;
  int? c;
  int? f;
  int? l;
  int? n;

  TickerSocket({
    this.tickerSocketE = null,
    this.e = null,
    this.s = null,
    this.tickerSocketP = null,
    this.p = null,
    this.w = null,
    this.x = null,
    this.tickerSocketC = null,
    this.q = null,
    this.tickerSocketB = null,
    this.b = null,
    this.tickerSocketA = null,
    this.a = null,
    this.tickerSocketO = null,
    this.h = null,
    this.tickerSocketL = null,
    this.v = null,
    this.tickerSocketQ = null,
    this.o = null,
    this.c = null,
    this.f = null,
    this.l = null,
    this.n = null,
  });

  factory TickerSocket.fromJson(Map<String, dynamic> json) => TickerSocket(
    tickerSocketE: json["e"],
    e: json["E"],
    s: json["s"],
    tickerSocketP: json["p"],
    p: json["P"],
    w: json["w"],
    x: json["x"],
    tickerSocketC: json["c"],
    q: json["Q"],
    tickerSocketB: json["b"],
    b: json["B"],
    tickerSocketA: json["a"],
    a: json["A"],
    tickerSocketO: json["o"],
    h: json["h"],
    tickerSocketL: json["l"],
    v: json["v"],
    tickerSocketQ: json["q"],
    o: json["O"],
    c: json["C"],
    f: json["F"],
    l: json["L"],
    n: json["n"],
  );

  Map<String, dynamic> toJson() => {
    "e": tickerSocketE,
    "E": e,
    "s": s,
    "p": tickerSocketP,
    "P": p,
    "w": w,
    "x": x,
    "c": tickerSocketC,
    "Q": q,
    "b": tickerSocketB,
    "B": b,
    "a": tickerSocketA,
    "A": a,
    "o": tickerSocketO,
    "h": h,
    "l": tickerSocketL,
    "v": v,
    "q": tickerSocketQ,
    "O": o,
    "C": c,
    "F": f,
    "L": l,
    "n": n,
  };
}
