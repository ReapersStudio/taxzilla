class UpdateDocumentRequest {
  String? name;
  String? description;

  UpdateDocumentRequest({this.name, this.description});

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
      };
}
