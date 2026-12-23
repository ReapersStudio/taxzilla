class CroBasedAssign {
  final String? cro;
  final String? pro;
  final String? croName;
  final String? proName;

  CroBasedAssign({
    this.cro,
    this.croName,
    this.pro,
    this.proName,
  });

  Map<String, dynamic> toJson() =>
      {if (cro != null) 'cro': cro, if (pro != null) 'pro': pro};
}
