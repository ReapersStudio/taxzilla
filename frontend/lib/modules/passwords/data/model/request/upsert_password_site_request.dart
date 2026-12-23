class UpsertPasswordSiteRequest {
  String title;
  String url;
  int? expiresInDays;

  UpsertPasswordSiteRequest({
    this.expiresInDays,
    required this.title,
    required this.url,
  });

  Map<String, dynamic> toJson() =>
      {'title': title, 'url': url, 'expiresInDays': expiresInDays};
}
