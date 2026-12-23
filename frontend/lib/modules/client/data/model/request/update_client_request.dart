class UpdateClientRequest {
  String? agent;
  String? cro;

  UpdateClientRequest({
    this.agent,
    this.cro,
  });

  Map<String, dynamic> toJson() => {
        if (agent != null) 'agent': agent,
        if (cro != null) 'cro': cro,
      };
}
