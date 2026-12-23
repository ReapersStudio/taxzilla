class CreateFolderRequest {
  String name;
  String? account;
  String? parent;

  CreateFolderRequest({
    required this.name,
    this.account,
    this.parent,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        if (account != null) 'account': account,
        if (parent != null) 'parent': parent,
      };
}
